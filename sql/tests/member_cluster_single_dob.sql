-- severity: warn
-- Members whose roster records carry more than one birth date. Chained
-- matches can merge two real people; these clusters need a human look.
SELECT x.member_id, count(DISTINCT r.dob) AS birth_dates
FROM staged.member_roster r
JOIN object.member_roster_xref x USING (roster_row_id)
GROUP BY x.member_id
HAVING count(DISTINCT r.dob) > 1;
