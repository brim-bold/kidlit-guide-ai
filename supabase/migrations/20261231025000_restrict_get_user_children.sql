-- Only return children that belong to the signed-in parent
CREATE OR REPLACE FUNCTION public.get_user_children(_parent_id uuid)
RETURNS TABLE(child_id uuid, child_name text, grade_level text, user_id uuid)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT p.id, p.child_name, p.grade_level, p.user_id
  FROM public.profiles p
  WHERE p.parent_id = _parent_id
    AND p.parent_id IN (
      SELECT me.id FROM public.profiles me WHERE me.user_id = auth.uid()
    )
$$;
