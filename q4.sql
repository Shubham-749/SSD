DELIMITER $$

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_subid INT;
    DECLARE v_name VARCHAR(100);

    -- Cursor to iterate over subscribers who have watched something
    DECLARE cur CURSOR FOR
        SELECT DISTINCT s.SubscriberID, sub.SubscriberName
        FROM WatchHistory s
        JOIN Subscribers sub ON s.SubscriberID = sub.SubscriberID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- Temp table for final consolidated result
    CREATE TEMPORARY TABLE IF NOT EXISTS tmp_report (
        SubscriberID INT,
        SubscriberName VARCHAR(100),
        Title VARCHAR(100),
        Genre VARCHAR(50),
        ReleaseYear INT,
        WatchTime INT
    );
    TRUNCATE TABLE tmp_report;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_subid, v_name;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Insert this subscriber's watch history into the report table
        INSERT INTO tmp_report
        SELECT v_subid, v_name, s.Title, s.Genre, s.ReleaseYear, w.WatchTime
        FROM WatchHistory w
        JOIN Shows s ON w.ShowID = s.ShowID
        WHERE w.SubscriberID = v_subid;
    END LOOP;

    CLOSE cur;

    -- Return the entire consolidated report
    SELECT * FROM tmp_report;
END$$

DELIMITER ;
