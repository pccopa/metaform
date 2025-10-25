-- ==========================================================
-- TAB 1: Nro Ticket
-- ==========================================================
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL)
VALUES ('TAB', 'Nro Ticket'); -- id = 1

-- INPUT Nro Ticket
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('INPUT', 'Nro Ticket', 'nroTicket', 1); -- id = 2

-- VALIDACION REGEX y REQUIRED
INSERT INTO ELEMENT_VALIDATION (CONSTRAINT_TYPE, VALIDATION, ELEMENT_ID)
VALUES ('REGEX', '^CATART-[0-9]{3}-2025$', 2),
       ('REQUIRED', 'true', 2);



-- ==========================================================
-- TAB 2: Tipo Cliente
-- ==========================================================
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL)
VALUES ('TAB', 'Tipo Cliente'); -- id = 3

-- SELECT: Tipo de cliente
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('SELECT', 'Tipo de cliente', 'TIPO_CLIENTE_ID', 3); -- id = 4


-- ==================== OPTION: Accidentado ART ====================
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'Accidentado ART', 4); -- id = 5

-- SELECT Tipo Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('SELECT', 'Tipo de documento', 'tipoDocumentoAsegurado', 5); -- id = 6

-- OPTION DNI
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'DNI', 6); -- id = 7

-- INPUT Nro Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('INPUT', 'Nro Documento', 'nroDocumentoAccidentado', 7); -- id = 8

-- VALIDACIONES Nro Documento DNI
INSERT INTO ELEMENT_VALIDATION (CONSTRAINT_TYPE, VALIDATION, ELEMENT_ID)
VALUES
    ('REGEX', '^[0-9]{1,8}$', 8),
    ('MIN', '6', 8),
    ('MAX', '9', 8),
    ('REQUIRED', 'true', 8);


-- ==================== OPTION: Accidentado AP ====================
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'Accidentado AP', 4); -- id = 9

-- SELECT Tipo Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('SELECT', 'Tipo de documento', 'tipoDocumentoAsegurado', 9); -- id = 10

-- OPTION DNI
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'DNI', 10); -- id = 11

-- INPUT Nro Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('INPUT', 'Nro Documento', 'nroDocumentoAccidentado', 11); -- id = 12

-- VALIDACIONES Nro Documento DNI
INSERT INTO ELEMENT_VALIDATION (CONSTRAINT_TYPE, VALIDATION, ELEMENT_ID)
VALUES
    ('REGEX', '^[0-9]{1,8}$', 12),
    ('MIN', '6', 12),
    ('MAX', '9', 12),
    ('REQUIRED', 'true', 12);


-- ==================== OPTION: Asegurado ====================
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'Asegurado', 4); -- id = 13

-- SELECT Tipo Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('SELECT', 'Tipo de documento', 'tipoDocumentoAsegurado', 13); -- id = 14

-- OPTION DNI
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'DNI', 14); -- id = 15

-- INPUT Nro Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('INPUT', 'Nro Documento', 'nroDocumentoAsegurado', 15); -- id = 16

-- VALIDACIONES Nro Documento DNI
INSERT INTO ELEMENT_VALIDATION (CONSTRAINT_TYPE, VALIDATION, ELEMENT_ID)
VALUES
    ('REGEX', '^[0-9]{1,8}$', 16),
    ('MIN', '6', 16),
    ('MAX', '9', 16),
    ('REQUIRED', 'true', 16);

-- OPTION CUIT/CUIL
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'CUIT/CUIL', 14); -- id = 17

-- INPUT Nro Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('INPUT', 'Nro Documento', 'nroDocumentoAsegurado', 17); -- id = 18

-- VALIDACIONES Nro Documento CUIT/CUIL
INSERT INTO ELEMENT_VALIDATION (CONSTRAINT_TYPE, VALIDATION, ELEMENT_ID)
VALUES
    ('MIN', '9', 18),
    ('MAX', '11', 18),
    ('REQUIRED', 'true', 18);


-- ==================== OPTION: Empleador ====================
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'Empleador', 4); -- id = 19

-- SELECT Tipo Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('SELECT', 'Tipo de documento', 'tipoDocumentoEmpleador', 19); -- id = 20

-- OPTION CUIT/CUIL
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, PARENT_ID)
VALUES ('OPTION', 'CUIT/CUIL', 20); -- id = 21

-- INPUT Nro Documento
INSERT INTO ELEMENT (ELEMENT_TYPE, LABEL, FIELD_PREDICATE, PARENT_ID)
VALUES ('INPUT', 'Nro Documento', 'nroDocumentoEmpleador', 21); -- id = 22

-- VALIDACIONES Nro Documento CUIT/CUIL
INSERT INTO ELEMENT_VALIDATION (CONSTRAINT_TYPE, VALIDATION, ELEMENT_ID)
VALUES
    ('MIN', '9', 22),
    ('MAX', '11', 22),
    ('REQUIRED', 'true', 22);
