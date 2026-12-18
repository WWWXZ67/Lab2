UPDATE paid_adult_students
SET address = 'Московская область, ' || address
WHERE address NOT LIKE 'Москва%' AND address IS NOT NULL;
