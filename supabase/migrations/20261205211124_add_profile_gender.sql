-- Gender, for grammatically-correct Hebrew attendance labels (e.g. the
-- default "present" label is נוכח/נוכחת depending on it). Defaults to
-- 'male' so existing profiles keep today's label until an admin sets it.
alter table profiles
  add column gender text not null default 'male',
  add constraint profiles_gender_check check (gender in ('male', 'female'));
