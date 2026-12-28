create index idx_words_category_id on public.words (category_id);
create index idx_words_definition_gin on public.words using gin (definition);
create index idx_words_derivation_gin on public.words using gin (derivation);

create index idx_groups_category_id on public.groups (category_id);
create index idx_word_groups_group_id on public.word_groups (group_id);

create index idx_word_relations_source on public.word_relations (source_word_id);
create index idx_word_relations_target on public.word_relations (target_word_id);
create index idx_word_relations_type on public.word_relations (relation_type_id);

create index idx_examples_formula_tokens_gin on public.examples using gin (formula_tokens);

create index idx_word_examples_word_id on public.word_examples (word_id);
create index idx_word_examples_example_id on public.word_examples (example_id);
create index idx_example_groups_group_id on public.example_groups (group_id);
create index idx_word_sound_features_feature_id on public.word_sound_features (sound_feature_id);
create index idx_phoneme_sound_features_feature_id on public.phoneme_sound_features (sound_feature_id);
