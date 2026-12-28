SET local check_function_bodies = off;

ALTER TABLE "public"."phonemes"
  DROP CONSTRAINT "phonemes_complement_phoneme_id_key";

CREATE OR REPLACE FUNCTION public.set_phoneme_complement (
  p_phoneme_id    uuid,
  p_complement_id uuid
)
  RETURNS void
  LANGUAGE plpgsql
  SET search_path TO ''
  AS $function$
declare
  v_pos_a public.enum_phoneme_position;
  v_pos_b public.enum_phoneme_position;
  v_old_a_partner uuid;
  v_old_b_partner uuid;
begin
  if auth.uid() is null then
    raise exception 'Authentication required';
  end if;

  select position, complement_phoneme_id
    into v_pos_a, v_old_a_partner
    from public.phonemes
   where id = p_phoneme_id;

  select position, complement_phoneme_id
    into v_pos_b, v_old_b_partner
    from public.phonemes
   where id = p_complement_id;

  if v_pos_a is null or v_pos_b is null then
    raise exception 'Phoneme not found';
  end if;

  if v_pos_a <> v_pos_b then
    raise exception 'Complementary phonemes must share the same position';
  end if;

  -- Unpair any previous partners back to self-complement
  if v_old_a_partner is not null and v_old_a_partner <> p_phoneme_id and v_old_a_partner <> p_complement_id then
    update public.phonemes
       set complement_phoneme_id = id
     where id = v_old_a_partner;
  end if;

  if v_old_b_partner is not null and v_old_b_partner <> p_complement_id and v_old_b_partner <> p_phoneme_id then
    update public.phonemes
       set complement_phoneme_id = id
     where id = v_old_b_partner;
  end if;

  -- Link p_phoneme_id <-> p_complement_id reciprocally (or self-complement if equal)
  if p_phoneme_id = p_complement_id then
    update public.phonemes
       set complement_phoneme_id = p_phoneme_id
     where id = p_phoneme_id;
  else
    update public.phonemes
       set complement_phoneme_id = p_complement_id
     where id = p_phoneme_id;

    update public.phonemes
       set complement_phoneme_id = p_phoneme_id
     where id = p_complement_id;
  end if;
end;
$function$;

ALTER TABLE "public"."phonemes"
  ADD CONSTRAINT "phonemes_unique_complement" UNIQUE (complement_phoneme_id) DEFERRABLE INITIALLY DEFERRED;

GRANT EXECUTE ON FUNCTION "public"."set_phoneme_complement"(uuid, uuid) TO PUBLIC, "anon", "authenticated";

REVOKE ALL ON FUNCTION "public"."set_phoneme_complement"(uuid, uuid) FROM "postgres";

GRANT EXECUTE ON FUNCTION "public"."set_phoneme_complement"(uuid, uuid) TO "postgres";

GRANT EXECUTE ON FUNCTION "public"."set_phoneme_complement"(uuid, uuid) TO "service_role";
