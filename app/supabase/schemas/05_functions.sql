create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create or replace function public.validate_stroke_segments()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  seg text;
begin
  foreach seg in array new.stroke_segments loop
    if seg !~ '^[0-2]{2}\.[0-2]{2}$' then
      raise exception 'Invalid stroke segment "%": expected format NN.NN with digits 0-2', seg;
    end if;
  end loop;
  return new;
end;
$$;

create or replace function public.enforce_word_relation_rules()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  v_is_symmetric boolean;
  v_is_one_to_one boolean;
  v_tmp uuid;
  v_conflict boolean;
begin
  select is_symmetric, is_one_to_one
    into v_is_symmetric, v_is_one_to_one
    from public.relation_types
   where id = new.relation_type_id;

  -- Canonicalize symmetric edges so (A, B) and (B, A) cannot both exist
  if v_is_symmetric and new.source_word_id > new.target_word_id then
    v_tmp := new.source_word_id;
    new.source_word_id := new.target_word_id;
    new.target_word_id := v_tmp;
  end if;

  if v_is_one_to_one then
    if v_is_symmetric then
      select exists (
        select 1
          from public.word_relations wr
         where wr.relation_type_id = new.relation_type_id
           and wr.id <> coalesce(new.id, '00000000-0000-0000-0000-000000000000'::uuid)
           and (
             wr.source_word_id in (new.source_word_id, new.target_word_id)
             or wr.target_word_id in (new.source_word_id, new.target_word_id)
           )
      ) into v_conflict;

      if v_conflict then
        raise exception 'One-to-one symmetric relation already exists for one of these words';
      end if;
    else
      select exists (
        select 1
          from public.word_relations wr
         where wr.relation_type_id = new.relation_type_id
           and wr.id <> coalesce(new.id, '00000000-0000-0000-0000-000000000000'::uuid)
           and (
             wr.source_word_id = new.source_word_id
             or wr.target_word_id = new.target_word_id
           )
      ) into v_conflict;

      if v_conflict then
        raise exception 'One-to-one directed relation already exists for source or target word';
      end if;
    end if;
  end if;

  return new;
end;
$$;
