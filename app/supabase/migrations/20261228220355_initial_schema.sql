SET local check_function_bodies = off;

CREATE EXTENSION "pg_trgm" SCHEMA "extensions";

CREATE TABLE "public"."categories" (
  "id"   uuid NOT NULL DEFAULT gen_random_uuid(),
  "slug" text NOT NULL,
  "name" text NOT NULL,
  CONSTRAINT "categories_pkey" PRIMARY KEY (id),
  CONSTRAINT "categories_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."categories"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."example_groups" (
  "example_id" uuid                     NOT NULL,
  "group_id"   uuid                     NOT NULL,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "example_groups_pkey" PRIMARY KEY (example_id, group_id)
);

ALTER TABLE "public"."example_groups"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."examples" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "formula_tokens" jsonb                    NOT NULL DEFAULT '[]'::jsonb,
  "english"        text                     NOT NULL DEFAULT ''::text,
  "tokipona"       text                     NOT NULL DEFAULT ''::text,
  "ithkuil"        text                     NOT NULL DEFAULT ''::text,
  "sort_order"     integer                  NOT NULL DEFAULT 0,
  "created_at"     timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at"     timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "examples_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."examples"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."groups" (
  "id"          uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "category_id" uuid                     NOT NULL,
  "slug"        text                     NOT NULL,
  "name"        text                     NOT NULL,
  "description" text                     NOT NULL DEFAULT ''::text,
  "expanded_md" text                     NOT NULL DEFAULT ''::text,
  "sort_order"  integer                  NOT NULL DEFAULT 0,
  "created_at"  timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at"  timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "groups_pkey" PRIMARY KEY (id),
  CONSTRAINT "groups_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."groups"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."pages" (
  "id"         uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "slug"       text                     NOT NULL,
  "title"      text                     NOT NULL,
  "body_md"    text                     NOT NULL DEFAULT ''::text,
  "sort_order" integer                  NOT NULL DEFAULT 0,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "pages_pkey" PRIMARY KEY (id),
  CONSTRAINT "pages_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."pages"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."phoneme_sound_features" (
  "phoneme_id"       uuid                     NOT NULL,
  "sound_feature_id" uuid                     NOT NULL,
  "created_at"       timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at"       timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "phoneme_sound_features_pkey" PRIMARY KEY (phoneme_id, sound_feature_id)
);

ALTER TABLE "public"."phoneme_sound_features"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."phonemes" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  CONSTRAINT "phonemes_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."phonemes"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."relation_types" (
  "id"            uuid    NOT NULL DEFAULT gen_random_uuid(),
  "slug"          text    NOT NULL,
  "name"          text    NOT NULL,
  "forward_label" text    NOT NULL,
  "reverse_label" text    NOT NULL,
  "is_symmetric"  boolean NOT NULL DEFAULT false,
  "is_one_to_one" boolean NOT NULL DEFAULT false,
  CONSTRAINT "relation_types_pkey" PRIMARY KEY (id),
  CONSTRAINT "relation_types_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."relation_types"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."sound_features" (
  "id"                  uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "name"                text                     NOT NULL,
  "description"         text                     NOT NULL DEFAULT ''::text,
  "opposite_feature_id" uuid,
  "created_at"          timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at"          timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "sound_features_name_key" UNIQUE (name),
  CONSTRAINT "sound_features_no_self_opposite" CHECK ((opposite_feature_id <> id)),
  CONSTRAINT "sound_features_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."sound_features"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."word_examples" (
  "id"         uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "word_id"    uuid                     NOT NULL,
  "example_id" uuid                     NOT NULL,
  "highlight"  text                     NOT NULL DEFAULT ''::text,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "word_examples_pkey" PRIMARY KEY (id),
  CONSTRAINT "word_examples_unique" UNIQUE (word_id, example_id, highlight)
);

ALTER TABLE "public"."word_examples"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."word_groups" (
  "word_id"    uuid                     NOT NULL,
  "group_id"   uuid                     NOT NULL,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "word_groups_pkey" PRIMARY KEY (word_id, group_id)
);

ALTER TABLE "public"."word_groups"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."word_relations" (
  "id"               uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "source_word_id"   uuid                     NOT NULL,
  "target_word_id"   uuid                     NOT NULL,
  "relation_type_id" uuid                     NOT NULL,
  "created_at"       timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at"       timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "word_relations_no_self" CHECK ((source_word_id <> target_word_id)),
  CONSTRAINT "word_relations_pkey" PRIMARY KEY (id),
  CONSTRAINT "word_relations_unique_edge" UNIQUE (source_word_id, target_word_id, relation_type_id)
);

ALTER TABLE "public"."word_relations"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."word_sound_features" (
  "word_id"          uuid                     NOT NULL,
  "sound_feature_id" uuid                     NOT NULL,
  "created_at"       timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at"       timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "word_sound_features_pkey" PRIMARY KEY (word_id, sound_feature_id)
);

ALTER TABLE "public"."word_sound_features"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."words" (
  "id"          uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "category_id" uuid                     NOT NULL,
  "spelling"    text,
  "definition"  text[]                   NOT NULL DEFAULT '{}'::text[],
  "expanded_md" text                     NOT NULL DEFAULT ''::text,
  "origins"     text                     NOT NULL DEFAULT ''::text,
  "derivation"  jsonb,
  "sort_order"  integer                  NOT NULL DEFAULT 0,
  "created_at"  timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at"  timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "words_pkey" PRIMARY KEY (id),
  CONSTRAINT "words_spelling_key" UNIQUE (spelling)
);

ALTER TABLE "public"."words"
  ENABLE ROW LEVEL SECURITY;

CREATE TYPE "public"."enum_category_type" AS ENUM (
  'function',
  'content'
);

ALTER TABLE "public"."categories"
  ADD COLUMN "type" public.enum_category_type NOT NULL;

CREATE TYPE "public"."enum_phoneme_position" AS ENUM (
  'onset',
  'vowel',
  'coda'
);

ALTER TABLE "public"."phonemes"
  ADD COLUMN "position" public.enum_phoneme_position NOT NULL;

ALTER TABLE "public"."phonemes"
  ADD COLUMN "character" text NOT NULL;

ALTER TABLE "public"."phonemes"
  ADD COLUMN "stroke_segments" text[] NOT NULL DEFAULT '{}'::text[];

ALTER TABLE "public"."phonemes"
  ADD COLUMN "complement_phoneme_id" uuid NOT NULL;

ALTER TABLE "public"."phonemes"
  ADD COLUMN "created_at" timestamp WITH time zone NOT NULL DEFAULT now();

ALTER TABLE "public"."phonemes"
  ADD COLUMN "updated_at" timestamp WITH time zone NOT NULL DEFAULT now();

CREATE TYPE "public"."enum_spelling_rule" AS ENUM (
  'none',
  'x_transform',
  'complement'
);

ALTER TABLE "public"."relation_types"
  ADD COLUMN "spelling_rule" public.enum_spelling_rule NOT NULL DEFAULT 'none'::public.enum_spelling_rule;

ALTER TABLE "public"."relation_types"
  ADD COLUMN "description" text NOT NULL DEFAULT ''::text;

ALTER TABLE "public"."relation_types"
  ADD COLUMN "created_at" timestamp WITH time zone NOT NULL DEFAULT now();

ALTER TABLE "public"."relation_types"
  ADD COLUMN "updated_at" timestamp WITH time zone NOT NULL DEFAULT now();

CREATE TYPE "public"."enum_syllable_shape" AS ENUM (
  'V',
  'CV',
  'VN',
  'CVN'
);

ALTER TABLE "public"."categories"
  ADD COLUMN "shape" public.enum_syllable_shape NOT NULL;

ALTER TABLE "public"."categories"
  ADD COLUMN "sort_order" integer NOT NULL DEFAULT 0;

ALTER TABLE "public"."categories"
  ADD COLUMN "description" text NOT NULL DEFAULT ''::text;

ALTER TABLE "public"."categories"
  ADD COLUMN "expanded_md" text NOT NULL DEFAULT ''::text;

ALTER TABLE "public"."categories"
  ADD COLUMN "created_at" timestamp WITH time zone NOT NULL DEFAULT now();

ALTER TABLE "public"."categories"
  ADD COLUMN "updated_at" timestamp WITH time zone NOT NULL DEFAULT now();

CREATE OR REPLACE FUNCTION public.enforce_word_relation_rules()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SET search_path TO ''
  AS $function$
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
$function$;

CREATE OR REPLACE FUNCTION public.set_updated_at()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SET search_path TO ''
  AS $function$
begin
  new.updated_at = now();
  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.validate_stroke_segments()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SET search_path TO ''
  AS $function$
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
$function$;

ALTER TABLE "public"."example_groups"
  ADD CONSTRAINT "example_groups_example_id_fkey" FOREIGN KEY (example_id) REFERENCES public.examples(id) ON DELETE CASCADE;

ALTER TABLE "public"."groups"
  ADD CONSTRAINT "groups_category_id_fkey" FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE RESTRICT;

ALTER TABLE "public"."example_groups"
  ADD CONSTRAINT "example_groups_group_id_fkey" FOREIGN KEY (group_id) REFERENCES public.groups(id) ON DELETE CASCADE;

ALTER TABLE "public"."phoneme_sound_features"
  ADD CONSTRAINT "phoneme_sound_features_phoneme_id_fkey" FOREIGN KEY (phoneme_id) REFERENCES public.phonemes(id) ON DELETE CASCADE;

ALTER TABLE "public"."phonemes"
  ADD CONSTRAINT "phonemes_complement_phoneme_id_fkey" FOREIGN KEY (complement_phoneme_id) REFERENCES public.phonemes(id) DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "public"."phonemes"
  ADD CONSTRAINT "phonemes_unique_pos_char" UNIQUE ("position", "character");

ALTER TABLE "public"."phoneme_sound_features"
  ADD CONSTRAINT "phoneme_sound_features_sound_feature_id_fkey" FOREIGN KEY (sound_feature_id) REFERENCES public.sound_features(id) ON DELETE CASCADE;

ALTER TABLE "public"."sound_features"
  ADD CONSTRAINT "sound_features_opposite_feature_id_fkey" FOREIGN KEY (opposite_feature_id) REFERENCES public.sound_features(id) ON DELETE SET NULL DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "public"."word_examples"
  ADD CONSTRAINT "word_examples_example_id_fkey" FOREIGN KEY (example_id) REFERENCES public.examples(id) ON DELETE CASCADE;

ALTER TABLE "public"."word_groups"
  ADD CONSTRAINT "word_groups_group_id_fkey" FOREIGN KEY (group_id) REFERENCES public.groups(id) ON DELETE CASCADE;

ALTER TABLE "public"."word_relations"
  ADD CONSTRAINT "word_relations_relation_type_id_fkey" FOREIGN KEY (relation_type_id) REFERENCES public.relation_types(id) ON DELETE RESTRICT;

ALTER TABLE "public"."word_sound_features"
  ADD CONSTRAINT "word_sound_features_sound_feature_id_fkey" FOREIGN KEY (sound_feature_id) REFERENCES public.sound_features(id) ON DELETE CASCADE;

ALTER TABLE "public"."words"
  ADD CONSTRAINT "words_category_id_fkey" FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE RESTRICT;

ALTER TABLE "public"."word_examples"
  ADD CONSTRAINT "word_examples_word_id_fkey" FOREIGN KEY (word_id) REFERENCES public.words(id) ON DELETE CASCADE;

ALTER TABLE "public"."word_groups"
  ADD CONSTRAINT "word_groups_word_id_fkey" FOREIGN KEY (word_id) REFERENCES public.words(id) ON DELETE CASCADE;

ALTER TABLE "public"."word_relations"
  ADD CONSTRAINT "word_relations_source_word_id_fkey" FOREIGN KEY (source_word_id) REFERENCES public.words(id) ON DELETE CASCADE;

ALTER TABLE "public"."word_relations"
  ADD CONSTRAINT "word_relations_target_word_id_fkey" FOREIGN KEY (target_word_id) REFERENCES public.words(id) ON DELETE CASCADE;

ALTER TABLE "public"."word_sound_features"
  ADD CONSTRAINT "word_sound_features_word_id_fkey" FOREIGN KEY (word_id) REFERENCES public.words(id) ON DELETE CASCADE;

CREATE INDEX idx_example_groups_group_id ON public.example_groups USING btree (group_id);

CREATE INDEX idx_examples_formula_tokens_gin ON public.examples USING gin (formula_tokens);

CREATE INDEX idx_groups_category_id ON public.groups USING btree (category_id);

CREATE INDEX idx_phoneme_sound_features_feature_id ON public.phoneme_sound_features USING btree (sound_feature_id);

CREATE INDEX idx_word_examples_example_id ON public.word_examples USING btree (example_id);

CREATE INDEX idx_word_examples_word_id ON public.word_examples USING btree (word_id);

CREATE INDEX idx_word_groups_group_id ON public.word_groups USING btree (group_id);

CREATE INDEX idx_word_relations_source ON public.word_relations USING btree (source_word_id);

CREATE INDEX idx_word_relations_target ON public.word_relations USING btree (target_word_id);

CREATE INDEX idx_word_relations_type ON public.word_relations USING btree (relation_type_id);

CREATE INDEX idx_word_sound_features_feature_id ON public.word_sound_features USING btree (sound_feature_id);

CREATE INDEX idx_words_category_id ON public.words USING btree (category_id);

CREATE INDEX idx_words_definition_gin ON public.words USING gin (definition);

CREATE INDEX idx_words_derivation_gin ON public.words USING gin (derivation);

CREATE TRIGGER trg_categories_updated_at
  BEFORE UPDATE ON public.categories
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_example_groups_updated_at
  BEFORE UPDATE ON public.example_groups
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_examples_updated_at
  BEFORE UPDATE ON public.examples
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_groups_updated_at
  BEFORE UPDATE ON public.groups
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_pages_updated_at
  BEFORE UPDATE ON public.pages
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_phoneme_sound_features_updated_at
  BEFORE UPDATE ON public.phoneme_sound_features
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_phonemes_updated_at
  BEFORE UPDATE ON public.phonemes
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_phonemes_validate_strokes
  BEFORE INSERT OR UPDATE ON public.phonemes
  FOR EACH ROW
  EXECUTE FUNCTION public.validate_stroke_segments();

CREATE TRIGGER trg_relation_types_updated_at
  BEFORE UPDATE ON public.relation_types
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_sound_features_updated_at
  BEFORE UPDATE ON public.sound_features
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_word_examples_updated_at
  BEFORE UPDATE ON public.word_examples
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_word_groups_updated_at
  BEFORE UPDATE ON public.word_groups
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_word_relations_rules
  BEFORE INSERT OR UPDATE ON public.word_relations
  FOR EACH ROW
  EXECUTE FUNCTION public.enforce_word_relation_rules();

CREATE TRIGGER trg_word_relations_updated_at
  BEFORE UPDATE ON public.word_relations
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_word_sound_features_updated_at
  BEFORE UPDATE ON public.word_sound_features
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER trg_words_updated_at
  BEFORE UPDATE ON public.words
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE POLICY "Owner delete categories" ON "public"."categories"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert categories" ON "public"."categories"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update categories" ON "public"."categories"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read categories" ON "public"."categories"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete example_groups" ON "public"."example_groups"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert example_groups" ON "public"."example_groups"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update example_groups" ON "public"."example_groups"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read example_groups" ON "public"."example_groups"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete examples" ON "public"."examples"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert examples" ON "public"."examples"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update examples" ON "public"."examples"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read examples" ON "public"."examples"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete groups" ON "public"."groups"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert groups" ON "public"."groups"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update groups" ON "public"."groups"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read groups" ON "public"."groups"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete pages" ON "public"."pages"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert pages" ON "public"."pages"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update pages" ON "public"."pages"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read pages" ON "public"."pages"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete phoneme_sound_features" ON "public"."phoneme_sound_features"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert phoneme_sound_features" ON "public"."phoneme_sound_features"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update phoneme_sound_features" ON "public"."phoneme_sound_features"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read phoneme_sound_features" ON "public"."phoneme_sound_features"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete phonemes" ON "public"."phonemes"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert phonemes" ON "public"."phonemes"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update phonemes" ON "public"."phonemes"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read phonemes" ON "public"."phonemes"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete relation_types" ON "public"."relation_types"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert relation_types" ON "public"."relation_types"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update relation_types" ON "public"."relation_types"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read relation_types" ON "public"."relation_types"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete sound_features" ON "public"."sound_features"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert sound_features" ON "public"."sound_features"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update sound_features" ON "public"."sound_features"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read sound_features" ON "public"."sound_features"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete word_examples" ON "public"."word_examples"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert word_examples" ON "public"."word_examples"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update word_examples" ON "public"."word_examples"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read word_examples" ON "public"."word_examples"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete word_groups" ON "public"."word_groups"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert word_groups" ON "public"."word_groups"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update word_groups" ON "public"."word_groups"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read word_groups" ON "public"."word_groups"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete word_relations" ON "public"."word_relations"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert word_relations" ON "public"."word_relations"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update word_relations" ON "public"."word_relations"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read word_relations" ON "public"."word_relations"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete word_sound_features" ON "public"."word_sound_features"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert word_sound_features" ON "public"."word_sound_features"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update word_sound_features" ON "public"."word_sound_features"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read word_sound_features" ON "public"."word_sound_features"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

CREATE POLICY "Owner delete words" ON "public"."words"
  FOR DELETE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner insert words" ON "public"."words"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Owner update words" ON "public"."words"
  FOR UPDATE
  TO "authenticated"
  USING ((auth.uid() IS NOT NULL))
  WITH CHECK ((auth.uid() IS NOT NULL));

CREATE POLICY "Public read words" ON "public"."words"
  FOR SELECT
  TO "anon", "authenticated"
  USING (true);

COMMENT ON EXTENSION "pg_trgm" IS 'text similarity measurement and index searching based on trigrams';

GRANT EXECUTE ON FUNCTION "public"."enforce_word_relation_rules"() TO PUBLIC, "anon", "authenticated";

REVOKE ALL ON FUNCTION "public"."enforce_word_relation_rules"() FROM "postgres";

GRANT EXECUTE ON FUNCTION "public"."enforce_word_relation_rules"() TO "postgres";

GRANT EXECUTE ON FUNCTION "public"."enforce_word_relation_rules"() TO "service_role";

GRANT EXECUTE ON FUNCTION "public"."set_updated_at"() TO PUBLIC, "anon", "authenticated";

REVOKE ALL ON FUNCTION "public"."set_updated_at"() FROM "postgres";

GRANT EXECUTE ON FUNCTION "public"."set_updated_at"() TO "postgres";

GRANT EXECUTE ON FUNCTION "public"."set_updated_at"() TO "service_role";

GRANT EXECUTE ON FUNCTION "public"."validate_stroke_segments"() TO PUBLIC, "anon", "authenticated";

REVOKE ALL ON FUNCTION "public"."validate_stroke_segments"() FROM "postgres";

GRANT EXECUTE ON FUNCTION "public"."validate_stroke_segments"() TO "postgres";

GRANT EXECUTE ON FUNCTION "public"."validate_stroke_segments"() TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."categories" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."categories" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."categories" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."categories" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."example_groups" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."example_groups" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."example_groups" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."example_groups" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."examples" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."examples" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."examples" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."examples" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."groups" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."groups" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."groups" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."groups" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."pages" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."pages" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."pages" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."pages" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."phoneme_sound_features" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."phoneme_sound_features" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."phoneme_sound_features" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."phoneme_sound_features" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."phonemes" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."phonemes" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."phonemes" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."phonemes" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."relation_types" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."relation_types" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."relation_types" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."relation_types" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."sound_features" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."sound_features" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."sound_features" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."sound_features" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_examples" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."word_examples" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_examples" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_examples" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_groups" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."word_groups" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_groups" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_groups" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_relations" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."word_relations" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_relations" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_relations" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_sound_features" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."word_sound_features" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_sound_features" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."word_sound_features" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."words" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."words" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."words" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."words" TO "service_role";
