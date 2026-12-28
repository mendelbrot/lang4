SET local check_function_bodies = off;

ALTER TABLE "public"."phonemes"
  DROP CONSTRAINT "phonemes_unique_complement";

DROP FUNCTION "public"."set_phoneme_complement"(uuid, uuid);
