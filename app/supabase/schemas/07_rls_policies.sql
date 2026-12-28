-- Bimodal access model:
--   - Explore mode (anon + authenticated): read-only SELECT on all tables.
--   - Edit mode (authenticated owner; public signups disabled): full write access.

alter table public.categories enable row level security;
alter table public.words enable row level security;
alter table public.groups enable row level security;
alter table public.word_groups enable row level security;
alter table public.relation_types enable row level security;
alter table public.word_relations enable row level security;
alter table public.examples enable row level security;
alter table public.word_examples enable row level security;
alter table public.example_groups enable row level security;
alter table public.phonemes enable row level security;
alter table public.sound_features enable row level security;
alter table public.word_sound_features enable row level security;
alter table public.phoneme_sound_features enable row level security;
alter table public.pages enable row level security;

-- categories
create policy "Public read categories"
  on public.categories for select to anon, authenticated using (true);
create policy "Owner insert categories"
  on public.categories for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update categories"
  on public.categories for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete categories"
  on public.categories for delete to authenticated using (auth.uid() is not null);

-- words
create policy "Public read words"
  on public.words for select to anon, authenticated using (true);
create policy "Owner insert words"
  on public.words for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update words"
  on public.words for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete words"
  on public.words for delete to authenticated using (auth.uid() is not null);

-- groups
create policy "Public read groups"
  on public.groups for select to anon, authenticated using (true);
create policy "Owner insert groups"
  on public.groups for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update groups"
  on public.groups for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete groups"
  on public.groups for delete to authenticated using (auth.uid() is not null);

-- word_groups
create policy "Public read word_groups"
  on public.word_groups for select to anon, authenticated using (true);
create policy "Owner insert word_groups"
  on public.word_groups for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update word_groups"
  on public.word_groups for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete word_groups"
  on public.word_groups for delete to authenticated using (auth.uid() is not null);

-- relation_types
create policy "Public read relation_types"
  on public.relation_types for select to anon, authenticated using (true);
create policy "Owner insert relation_types"
  on public.relation_types for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update relation_types"
  on public.relation_types for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete relation_types"
  on public.relation_types for delete to authenticated using (auth.uid() is not null);

-- word_relations
create policy "Public read word_relations"
  on public.word_relations for select to anon, authenticated using (true);
create policy "Owner insert word_relations"
  on public.word_relations for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update word_relations"
  on public.word_relations for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete word_relations"
  on public.word_relations for delete to authenticated using (auth.uid() is not null);

-- examples
create policy "Public read examples"
  on public.examples for select to anon, authenticated using (true);
create policy "Owner insert examples"
  on public.examples for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update examples"
  on public.examples for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete examples"
  on public.examples for delete to authenticated using (auth.uid() is not null);

-- word_examples
create policy "Public read word_examples"
  on public.word_examples for select to anon, authenticated using (true);
create policy "Owner insert word_examples"
  on public.word_examples for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update word_examples"
  on public.word_examples for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete word_examples"
  on public.word_examples for delete to authenticated using (auth.uid() is not null);

-- example_groups
create policy "Public read example_groups"
  on public.example_groups for select to anon, authenticated using (true);
create policy "Owner insert example_groups"
  on public.example_groups for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update example_groups"
  on public.example_groups for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete example_groups"
  on public.example_groups for delete to authenticated using (auth.uid() is not null);

-- phonemes
create policy "Public read phonemes"
  on public.phonemes for select to anon, authenticated using (true);
create policy "Owner insert phonemes"
  on public.phonemes for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update phonemes"
  on public.phonemes for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete phonemes"
  on public.phonemes for delete to authenticated using (auth.uid() is not null);

-- sound_features
create policy "Public read sound_features"
  on public.sound_features for select to anon, authenticated using (true);
create policy "Owner insert sound_features"
  on public.sound_features for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update sound_features"
  on public.sound_features for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete sound_features"
  on public.sound_features for delete to authenticated using (auth.uid() is not null);

-- word_sound_features
create policy "Public read word_sound_features"
  on public.word_sound_features for select to anon, authenticated using (true);
create policy "Owner insert word_sound_features"
  on public.word_sound_features for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update word_sound_features"
  on public.word_sound_features for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete word_sound_features"
  on public.word_sound_features for delete to authenticated using (auth.uid() is not null);

-- phoneme_sound_features
create policy "Public read phoneme_sound_features"
  on public.phoneme_sound_features for select to anon, authenticated using (true);
create policy "Owner insert phoneme_sound_features"
  on public.phoneme_sound_features for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update phoneme_sound_features"
  on public.phoneme_sound_features for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete phoneme_sound_features"
  on public.phoneme_sound_features for delete to authenticated using (auth.uid() is not null);

-- pages
create policy "Public read pages"
  on public.pages for select to anon, authenticated using (true);
create policy "Owner insert pages"
  on public.pages for insert to authenticated with check (auth.uid() is not null);
create policy "Owner update pages"
  on public.pages for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "Owner delete pages"
  on public.pages for delete to authenticated using (auth.uid() is not null);
