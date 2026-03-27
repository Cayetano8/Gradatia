-- Core schema for Gradatia MVP (PostgreSQL)
create extension if not exists pgcrypto;

create table if not exists users (
  id uuid primary key default gen_random_uuid(),
  email text not null unique,
  password_hash text not null,
  role text not null check (role in ('patient','psychologist','admin')),
  preferred_language text not null default 'en' check (preferred_language in ('en','es'))
);

create table if not exists psychologists (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users(id) on delete cascade,
  full_name text not null
);

create table if not exists patients (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users(id) on delete cascade,
  psychologist_id uuid not null references psychologists(id) on delete restrict,
  full_name text not null
);

create table if not exists conversations (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references patients(id) on delete cascade,
  psychologist_id uuid not null references psychologists(id) on delete restrict
);

create table if not exists messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references conversations(id) on delete cascade,
  role text not null check (role in ('patient','assistant','psychologist','system')),
  content text not null
);

create table if not exists summaries (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references conversations(id) on delete cascade,
  summary_text text not null,
  risk_level text not null default 'low' check (risk_level in ('low','medium','high','critical'))
);

create table if not exists alerts (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references patients(id) on delete cascade,
  severity text not null check (severity in ('medium','high','critical')),
  reason text not null
);

create table if not exists patient_documents (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references patients(id) on delete cascade,
  file_name text not null
);

create table if not exists usage_limits (
  id uuid primary key default gen_random_uuid(),
  owner_user_id uuid not null references users(id) on delete cascade,
  daily_token_budget integer not null default 10000
);

create table if not exists audit_logs (
  id uuid primary key default gen_random_uuid(),
  actor_user_id uuid references users(id) on delete set null,
  action text not null,
  created_at timestamptz not null default now()
);
