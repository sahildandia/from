create extension if not exists pgcrypto;

create table if not exists public.student_registrations (
  id uuid primary key default gen_random_uuid(),
  full_name text not null check (char_length(full_name) between 2 and 100),
  college text not null check (char_length(college) between 2 and 160),
  email text not null check (char_length(email) <= 180),
  whatsapp text not null check (char_length(whatsapp) between 8 and 20),
  aws_registered text not null check (aws_registered in ('Yes','No')),
  aws_proof_path text,
  sidequest_registered text not null check (sidequest_registered in ('Yes','No')),
  sidequest_proof_path text,
  consent boolean not null default false check (consent = true),
  created_at timestamptz not null default now()
);

alter table public.student_registrations enable row level security;

drop policy if exists "Allow anonymous student registration submissions" on public.student_registrations;
create policy "Allow anonymous student registration submissions"
on public.student_registrations for insert to anon
with check (consent = true);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('registration-proofs', 'registration-proofs', false, 5242880, array['image/jpeg','image/png','image/webp','application/pdf'])
on conflict (id) do update set public = false, file_size_limit = 5242880, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Allow anonymous proof uploads" on storage.objects;
create policy "Allow anonymous proof uploads"
on storage.objects for insert to anon
with check (bucket_id = 'registration-proofs');

-- No public SELECT, UPDATE, or DELETE policies are created.
-- Review submissions in Supabase Dashboard > Table Editor > student_registrations.
