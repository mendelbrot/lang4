create table public.categories (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  type public.enum_category_type not null,
  shape public.enum_syllable_shape not null,
  sort_order integer not null default 0,
  description text not null default '',
  expanded_md text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.words (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references public.categories(id) on delete restrict,
  spelling text unique,
  definition text[] not null default '{}',
  expanded_md text not null default '',
  origins text not null default '',
  derivation jsonb,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.groups (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references public.categories(id) on delete restrict,
  slug text not null unique,
  name text not null,
  description text not null default '',
  expanded_md text not null default '',
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.word_groups (
  word_id uuid not null references public.words(id) on delete cascade,
  group_id uuid not null references public.groups(id) on delete cascade,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (word_id, group_id)
);

create table public.relation_types (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  forward_label text not null,
  reverse_label text not null,
  is_symmetric boolean not null default false,
  is_one_to_one boolean not null default false,
  spelling_rule public.enum_spelling_rule not null default 'none',
  description text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.word_relations (
  id uuid primary key default gen_random_uuid(),
  source_word_id uuid not null references public.words(id) on delete cascade,
  target_word_id uuid not null references public.words(id) on delete cascade,
  relation_type_id uuid not null references public.relation_types(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint word_relations_no_self check (source_word_id <> target_word_id),
  constraint word_relations_unique_edge unique (source_word_id, target_word_id, relation_type_id)
);

create table public.examples (
  id uuid primary key default gen_random_uuid(),
  formula_tokens jsonb not null default '[]'::jsonb,
  english text not null default '',
  tokipona text not null default '',
  ithkuil text not null default '',
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.example_groups (
  example_id uuid not null references public.examples(id) on delete cascade,
  group_id uuid not null references public.groups(id) on delete cascade,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (example_id, group_id)
);

create table public.word_examples (
  id uuid primary key default gen_random_uuid(),
  word_id uuid not null references public.words(id) on delete cascade,
  example_id uuid not null references public.examples(id) on delete cascade,
  highlight text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint word_examples_unique unique (word_id, example_id, highlight)
);

create table public.phonemes (
  id uuid primary key default gen_random_uuid(),
  position public.enum_phoneme_position not null,
  character text not null,
  stroke_segments text[] not null default '{}',
  complement_phoneme_id uuid not null references public.phonemes(id) deferrable initially deferred,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint phonemes_unique_pos_char unique (position, character)
);

create table public.sound_features (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  description text not null default '',
  opposite_feature_id uuid references public.sound_features(id) on delete set null deferrable initially deferred,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint sound_features_no_self_opposite check (opposite_feature_id <> id)
);

create table public.word_sound_features (
  word_id uuid not null references public.words(id) on delete cascade,
  sound_feature_id uuid not null references public.sound_features(id) on delete cascade,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (word_id, sound_feature_id)
);

create table public.phoneme_sound_features (
  phoneme_id uuid not null references public.phonemes(id) on delete cascade,
  sound_feature_id uuid not null references public.sound_features(id) on delete cascade,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (phoneme_id, sound_feature_id)
);

create table public.pages (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title text not null,
  body_md text not null default '',
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
