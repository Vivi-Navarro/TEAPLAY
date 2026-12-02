-- TEA PLAY - schema_v1.0.sql
-- Equipo Los Fresitos - DDS v1.0 (IEEE 1016), seccion 4.5
-- PostgreSQL 13+ / Supabase. Crea las 8 tablas TB-01 a TB-08 en orden de dependencias.
-- Mismo script que P05, hoja "4. SQL".
--
-- En Supabase, auth.users ya existe: corre el script tal cual en el SQL Editor.
-- En un PostgreSQL local, descomenta las 2 lineas siguientes antes de correrlo:
-- CREATE SCHEMA IF NOT EXISTS auth;
-- CREATE TABLE IF NOT EXISTS auth.users (id UUID PRIMARY KEY);

-- TB-01 / CL-01 UserProfile (RF-01, RF-08)
CREATE TABLE public.user_profiles (
  id         UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  name       VARCHAR(100) NOT NULL,
  type       VARCHAR(10)  NOT NULL CHECK (type IN ('parent', 'child')),
  created_at TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- TB-02 / CL-02 ChildProfile (RF-07)
CREATE TABLE public.child_profiles (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  parent_id  UUID        NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  name       VARCHAR(80) NOT NULL,
  birth_year SMALLINT    NOT NULL CHECK (birth_year BETWEEN 2005 AND 2026),
  avatar     VARCHAR(16) NOT NULL DEFAULT '🧒',
  UNIQUE (parent_id, name)
);

-- TB-03 / CL-03 Game (RF-05)
CREATE TABLE public.games (
  id             VARCHAR(50)  PRIMARY KEY,
  name           VARCHAR(100) NOT NULL,
  description    TEXT         NOT NULL,
  age_range      VARCHAR(10)  NOT NULL CHECK (age_range IN ('4-6', '7-9', '10-12', '13-16')),
  difficulty     VARCHAR(10)  NOT NULL CHECK (difficulty IN ('facil', 'medio', 'dificil')),
  skill_category VARCHAR(30)  NOT NULL,
  is_playable    BOOLEAN      NOT NULL DEFAULT false
);

-- TB-04 / CL-04 GameSession (RF-02)
CREATE TABLE public.game_sessions (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id          UUID        NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  game_id          VARCHAR(50) NOT NULL REFERENCES public.games(id) ON DELETE RESTRICT,
  score            INTEGER     NOT NULL DEFAULT 0 CHECK (score >= 0),
  duration_seconds INTEGER     NOT NULL DEFAULT 0 CHECK (duration_seconds >= 0),
  completed        BOOLEAN     NOT NULL DEFAULT false,
  played_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_game_sessions_user_played ON public.game_sessions (user_id, played_at DESC);

-- TB-05 / CL-05 Progress (RF-02, RF-04, RF-08) - tabla N:M con PK compuesta
CREATE TABLE public.progress (
  user_id      UUID        NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  game_id      VARCHAR(50) NOT NULL REFERENCES public.games(id) ON DELETE RESTRICT,
  best_score   INTEGER     NOT NULL DEFAULT 0 CHECK (best_score >= 0),
  times_played INTEGER     NOT NULL DEFAULT 0 CHECK (times_played >= 0),
  updated_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, game_id)
);

-- TB-06 / CL-06 Achievement (RF-04)
CREATE TABLE public.achievements (
  achievement_key VARCHAR(50)  PRIMARY KEY,
  title           VARCHAR(100) NOT NULL,
  description     VARCHAR(255) NOT NULL,
  category        VARCHAR(30)  NOT NULL
);

-- TB-07 / CL-07 UserAchievement (RF-04, RF-08) - tabla N:M
CREATE TABLE public.user_achievements (
  user_id         UUID        NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  achievement_key VARCHAR(50) NOT NULL REFERENCES public.achievements(achievement_key) ON DELETE RESTRICT,
  unlocked_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, achievement_key)
);

-- TB-08 / CL-08 Article (RF-03)
CREATE TABLE public.articles (
  slug            VARCHAR(80)  PRIMARY KEY,
  title           VARCHAR(150) NOT NULL,
  category        VARCHAR(30)  NOT NULL CHECK (category IN ('fundamentos', 'familia', 'escuela', 'salud', 'recursos')),
  read_time       SMALLINT     NOT NULL CHECK (read_time > 0),
  target_audience VARCHAR(50)  NOT NULL,
  content         TEXT         NOT NULL
);
