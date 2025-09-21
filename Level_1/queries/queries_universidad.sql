
-- -------------------
-- Start of querys for 'universidad'
-- -------------------

USE universidad;

-- 1 Returns a list with the first name, middle name, and first name of all students. The list must be sorted alphabetically from lowest to highest by first name, middle name, and first name.

SELECT
	apellido1,
    apellido2,
    nombre
FROM persona
WHERE
	tipo = 'alumno'
ORDER BY 
	apellido1 ASC,
	apellido2 ASC,
    nombre ASC;
    
-- 2 Find out the name and both surnames of students who have not registered their telephone number in the database.

SELECT 
	nombre,
    apellido1,
    apellido2
FROM persona
WHERE 
	telefono IS NULL AND
    tipo = 'alumno';

-- 3 Returns the list of students who were born in 1999.

SELECT
	nombre,
    apellido1,
    apellido2,
    fecha_nacimiento
FROM persona
WHERE 
	tipo = 'alumno' AND
	YEAR(fecha_nacimiento) = 1999; 

-- 4 Returns the list of teachers who have not registered their telephone number in the database and whose NIF ends in K.
    
SELECT nombre
FROM persona
WHERE
	telefono IS NULL AND
    RIGHT(nif, 1) = 'K'; 
    
-- 5 Returns the list of subjects taught in the first semester, in the third year of the degree that has the identifier 7.
    
SELECT nombre
FROM asignatura
WHERE 
	cuatrimestre = 1 
    AND curso = 3
    AND id_grado = 7;

-- 6 Returns a list of professors along with the name of the department they are linked to. The list should return four columns, first name, second name, first name, and department name. The result will be sorted alphabetically from lowest to highest by last name and first name.

SELECT
    persona.apellido2,
    persona.apellido1,
    persona.nombre,
    departamento.nombre
FROM
    persona 
JOIN
	profesor
    ON persona.id = profesor.id_profesor
JOIN
	departamento
    ON profesor.id_departamento = departamento.id
WHERE
	persona.tipo = 'profesor';
	

-- 7 Returns a list with the name of the subjects, start year and end year of the school year of the student with NIF 26902806M.

SELECT
	asignatura.nombre,
    curso_escolar.anyo_inicio,
    curso_escolar.anyo_fin,
    persona.nif
FROM 
	asignatura
JOIN
	alumno_se_matricula_asignatura AS asma
    ON asignatura.id = asma.id_asignatura
JOIN 
	curso_escolar
    ON asma.id_curso_escolar = curso_escolar.id
JOIN 
	persona
    ON asma.id_alumno = persona.id
WHERE
	persona.nif = '26902806M';
    
-- 8 Returns a list with the names of all the departments that have professors who teach a subject in the Degree in Computer Engineering (2015 Syllabus).

SELECT
	departamento.nombre
FROM
	departamento
JOIN
	profesor
    ON departamento.id = profesor.id_departamento  
JOIN 
	asignatura
    ON asignatura.id_profesor = profesor.id_profesor  
WHERE
	asignatura.id = 4;

-- 9 Returns a list of all students who have enrolled in a subject during the 2018/2019 school year.

SELECT DISTINCT
	persona.nombre
FROM
	persona
JOIN 
	alumno_se_matricula_asignatura AS asma
    ON persona.id = asma.id_alumno
JOIN
	curso_escolar
    ON curso_escolar.id = asma.id_curso_escolar
WHERE
	curso_escolar.id = 5;
	
-- Solve the following 6 queries using LEFT JOIN and RIGHT JOIN clauses.
    
    
-- 1 Returns a list with the names of all professors and the departments they are associated with. The list should also show those professors who do not have any associated departments. The list should return four columns, department name, first last name, second last name and professor's name. The result will be sorted alphabetically from lowest to highest by department name, last names and first name.



SELECT
	departamento.nombre AS 'departamento',
	p.apellido1,
    p.apellido2,
    p.nombre
FROM 
	persona AS p
LEFT JOIN 
	profesor
    ON profesor.id_profesor = p.id
LEFT JOIN
	departamento
    ON departamento.id = profesor.id_departamento  
WHERE
	p.tipo = 'profesor'
ORDER BY
	departamento.nombre ASC,
    p.apellido1 ASC,
    p.apellido2 ASC;

-- 2 Returns a list of teachers who are not associated with a department.

SELECT
	departamento.nombre,
	p.nombre
FROM
	persona AS p
LEFT JOIN
	profesor
    ON profesor.id_profesor = p.id
LEFT JOIN
	departamento
    ON departamento.id = profesor.id_departamento
WHERE
	p.tipo = 'profesor' AND
    departamento.nombre IS NULL;

-- 3 Returns a list of departments that do not have associated professors.

SELECT 
	departamento.nombre,
	persona.nombre
FROM
	persona
LEFT JOIN
	profesor
    ON persona.id = profesor.id_profesor
RIGHT JOIN
	departamento
    ON departamento.id = profesor.id_departamento
WHERE
	profesor.id_departamento is NULL;
	
-- 4 Returns a list of teachers who do not teach any subjects.

SELECT
	asignatura.nombre AS 'asignatura',
    persona.nombre AS 'profesor'
FROM
	asignatura
JOIN
	profesor
    ON asignatura.id = profesor.id_profesor
RIGHT JOIN
	persona
	ON profesor.id_profesor = persona.id
WHERE
	asignatura.nombre IS NULL;

-- 5 Returns a list of subjects that do not have an assigned teacher.
SELECT
	asignatura.nombre
FROM
	asignatura
LEFT JOIN
	profesor
	ON asignatura.id = profesor.id_profesor
WHERE 
    profesor.id_profesor IS NULL;
    
-- 6 Returns a list of all departments that have not taught subjects in any school year.
	

SELECT
	departamento.nombre
FROM
	departamento
LEFT JOIN
	profesor
	ON departamento.id = profesor.id_profesor
LEFT JOIN
	asignatura
	ON profesor.id_profesor = asignatura.id_profesor
WHERE
	asignatura.id_profesor IS NULL;
	
	
-- Summary querys
	
-- 1 Returns the total number of students there are.

SELECT 
	COUNT(id)
FROM 
	persona
WHERE
	persona.tipo = 'alumno';
    
-- 2 Calculate how many students were born in 1999.

SELECT 
	COUNT(id)
FROM 
	persona	
WHERE
	persona.tipo = 'alumno' AND
    YEAR(fecha_nacimiento) = 1999;
    
-- 3 Calculate how many professors there are in each department. The result should only show two columns, one with the name of the department and another with the number of professors in that department. The result should only include departments that have associate professors and should be sorted from highest to lowest by the number of professors.

SELECT
	departamento.nombre AS 'departamento',
    COUNT(profesor.id_profesor) AS 'cantidad profesores'
FROM
	departamento
LEFT JOIN
	profesor
    ON departamento.id = profesor.id_departamento
GROUP BY
	departamento.nombre
HAVING
	COUNT(profesor.id_profesor) > 0
ORDER BY
	COUNT(profesor.id_profesor);

-- 4 Returns a list of all departments and the number of professors in each of them. Note that there may be departments that do not have associated professors. These departments must also appear in the list.

SELECT
	departamento.nombre AS 'departamento',
    COUNT(profesor.id_profesor) AS 'cantidad profesores'
FROM
	departamento
LEFT JOIN
	profesor
    ON departamento.id = profesor.id_departamento
GROUP BY
	departamento.nombre
ORDER BY
	COUNT(profesor.id_profesor);
	
-- 5 Returns a list with the names of all the degrees in the database and the number of subjects each has. Note that there may be degrees that do not have associated subjects. These degrees must also appear in the list. The result must be ordered from highest to lowest by the number of subjects.

SELECT
	grado.nombre,
    COUNT(asignatura.id) AS 'cantidad asignaturas'
FROM
	grado
LEFT JOIN
	asignatura
    ON grado.id = asignatura.id_grado
GROUP BY
	grado.nombre
ORDER BY
	COUNT(asignatura.id) DESC;
    
-- 6 Returns a list with the name of all the degrees existing in the database and the number of subjects each one has, of the degrees that have more than 40 associated subjects.
    
SELECT
	grado.nombre,
    COUNT(asignatura.id) AS 'cantidad asignaturas'
FROM
	grado
LEFT JOIN
	asignatura
    ON grado.id = asignatura.id_grado
GROUP BY
	grado.nombre
HAVING
	 COUNT(asignatura.id) > 40
ORDER BY
	COUNT(asignatura.id) DESC;
    
-- 7 Returns a list showing the name of the degrees and the sum of the total number of credits for each type of subject. The result should have three columns: name of the degree, type of subject, and the sum of the credits for all subjects of that type.

SELECT 
	grado.nombre,
    asignatura.tipo,
    SUM(asignatura.creditos) AS 'total creditos'
FROM
	grado
JOIN
	asignatura
    ON grado.id = asignatura.id_grado
GROUP BY
	grado.nombre,
    asignatura.tipo
ORDER BY
	SUM(asignatura.creditos) ASC;

-- 8 Returns a list showing how many students have enrolled in a subject in each of the school years. The result should show two columns, one column with the year the school year started and another with the number of students enrolled.

SELECT 
	COUNT(persona.id) AS 'cantidad estudiantes',
	curso_escolar.anyo_inicio
FROM
	persona
JOIN
	alumno_se_matricula_asignatura AS asma
    ON persona.id = asma.id_alumno
JOIN
	curso_escolar
    ON asma.id_curso_escolar = curso_escolar.id
WHERE
	persona.tipo = 'alumno' AND
    asma.id_asignatura IS NOT NULL
GROUP BY
	curso_escolar.anyo_inicio;
    
-- 9 Returns a list with the number of subjects taught by each teacher. The list must take into account those teachers who do not teach any subjects. The result will show five columns: id, name, first name, second name and number of subjects. The result will be sorted from highest to lowest by the number of subjects.

SELECT
	persona.id,
    persona.nombre,
    persona.apellido1,
    persona.apellido2,
    COUNT(asignatura.id) 'asignaturas impartidas'
FROM
	persona
LEFT JOIN
	profesor
    ON persona.id = profesor.id_profesor
LEFT JOIN 
	asignatura
    ON profesor.id_profesor = asignatura.id_profesor
GROUP BY
	persona.id
ORDER BY 
    COUNT(asignatura.id) DESC;

-- 10 Returns all the data of the youngest student.

SELECT *
FROM persona
WHERE
	tipo = 'alumno' AND
    fecha_nacimiento = (SELECT MAX(fecha_nacimiento) FROM persona);
    
-- 11 Returns a list of professors who have an associated department and who do not teach any subjects.
    

SELECT
	persona.nombre
FROM
	persona
LEFT JOIN
	profesor
    ON persona.id = profesor.id_profesor
LEFT JOIN
	asignatura
    ON profesor.id_profesor = asignatura.id_profesor
WHERE
	profesor.id_departamento IS NOT NULL AND
    asignatura.id_profesor IS NULL;
	