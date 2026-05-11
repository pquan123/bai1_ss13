/*
Phần A
UPDATE tái hiện lỗi
UPDATE Appointments
SET appointment_date = '2024-01-10 08:00:00'
WHERE appointment_id = 104;
Giải thích
OLD.appointment_date → ngày khám cũ trước khi UPDATE.
NEW.appointment_date → ngày khám mới sau khi UPDATE.

Lỗi xảy ra vì Trigger cũ kiểm tra OLD.appointment_date với NOW() thay vì kiểm tra NEW.appointment_date.
Do đó hệ thống không phát hiện người dùng đang cập nhật lịch về quá khứ.
*/
-- Phần B
USE RikkeiClinicDB;
-- DROP Trigger cũ
DROP TRIGGER IF EXISTS PreventPastAppointments;
-- CREATE Trigger mới
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE
ON Appointments
FOR EACH ROW
BEGIN

    IF NEW.appointment_date < NOW() THEN
    
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Không được dời lịch về quá khứ';

    END IF;

END //

DELIMITER ;