DELIMITER $$

DROP PROCEDURE IF EXISTS PrintAllSubscribersHistory;

CREATE PROCEDURE PrintAllSubscribersHistory()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_subid INT;
    DECLARE v_name VARCHAR(100);

    -- Cursor over all subscribers
    DECLARE cur CURSOR FOR
        SELECT SubscriberID, SubscriberName FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- Temp table for final consolidated report
    CREATE TEMPORARY TABLE IF NOT EXISTS tmp_history (
        SubscriberID INT,
        SubscriberName VARCHAR(100),
        Title VARCHAR(100),
        Genre VARCHAR(50),
        ReleaseYear INT,
        WatchTime INT
    );
    TRUNCATE TABLE tmp_history;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_subid, v_name;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Insert subscriber’s history (or NULLs if none exist)
        INSERT INTO tmp_history
        SELECT v_subid, v_name, s.Title, s.Genre, s.ReleaseYear, w.WatchTime
        FROM Subscribers sub
        LEFT JOIN WatchHistory w ON sub.SubscriberID = w.SubscriberID
        LEFT JOIN Shows s ON w.ShowID = s.ShowID
        WHERE sub.SubscriberID = v_subid;
    END LOOP;

    CLOSE cur;

    -- Return the consolidated result
    SELECT * FROM tmp_history;
END$$

DELIMITER ;