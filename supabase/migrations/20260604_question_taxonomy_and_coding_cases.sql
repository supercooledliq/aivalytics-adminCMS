alter table public.questions
  add column if not exists subject_id uuid references public.subjects(id) on delete set null,
  add column if not exists topic_id uuid references public.topics(id) on delete set null,
  add column if not exists subtopic_id uuid references public.subtopics(id) on delete set null;

create index if not exists idx_questions_subject_id
  on public.questions(subject_id);

create index if not exists idx_questions_topic_id
  on public.questions(topic_id);

create index if not exists idx_questions_subtopic_id
  on public.questions(subtopic_id);
