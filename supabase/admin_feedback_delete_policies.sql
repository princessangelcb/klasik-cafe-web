-- Allow authenticated admin accounts to delete customer feedback.
-- Run in Supabase Dashboard > SQL Editor for the project used by this app.

grant delete on table public.reviews, public.suggestions to authenticated;

drop policy if exists "Admins can delete reviews" on public.reviews;
create policy "Admins can delete reviews"
on public.reviews
for delete
to authenticated
using (
  exists (
    select 1
    from public.profiles as p
    where p.id = (select auth.uid())
      and p.role = 'admin'
  )
);

drop policy if exists "Admins can delete suggestions" on public.suggestions;
create policy "Admins can delete suggestions"
on public.suggestions
for delete
to authenticated
using (
  exists (
    select 1
    from public.profiles as p
    where p.id = (select auth.uid())
      and p.role = 'admin'
  )
);
