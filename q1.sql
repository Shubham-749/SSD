DELIMITER $$

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_name VARCHAR(100);

    -- Cursor must be declared immediately after variables
    DECLARE cur CURSOR FOR
        SELECT SubscriberName FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- Now we can safely create/truncate the temp table
    CREATE TEMPORARY TABLE IF NOT EXISTS tmp_names (name VARCHAR(100));
    TRUNCATE TABLE tmp_names;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_name;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO tmp_names VALUES (v_name);
    END LOOP;

    CLOSE cur;

    -- Return all rows at once
    SELECT name AS SubscriberName FROM tmp_names;
END$$

DELIMITER ;