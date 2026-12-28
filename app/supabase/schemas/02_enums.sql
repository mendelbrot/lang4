create type public.enum_category_type as enum (
  'function',
  'content'
);

create type public.enum_syllable_shape as enum (
  'V',
  'CV',
  'VN',
  'CVN'
);

create type public.enum_phoneme_position as enum (
  'onset',
  'vowel',
  'coda'
);

create type public.enum_sound_feature as enum (
  'fuzzy',
  'soft',
  'sharp',
  'high',
  'low',
  'flow',
  'inward',
  'breath',
  'sym'
);

create type public.enum_spelling_rule as enum (
  'none',
  'x_transform',
  'complement'
);
