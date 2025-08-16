DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN in_subName VARCHAR(100))
BEGIN
    DECLARE cnt INT DEFAULT 0;
    DECLARE new_id INT;

    SELECT COUNT(*) INTO cnt
    FROM Subscribers
    WHERE LOWER(SubscriberName) = LOWER(in_subName);

    IF cnt = 0 THEN
        SELECT IFNULL(MAX(SubscriberID), 0) + 1 INTO new_id FROM Subscribers;
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (new_id, in_subName, CURDATE());

        SELECT CONCAT('Inserted subscriber with ID=', new_id) AS Message;
    ELSE
        SELECT CONCAT('Subscriber \"', in_subName, '\" already exists') AS Message;
    END IF;
END$$

DELIMITER ;