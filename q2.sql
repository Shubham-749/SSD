DELIMITER $$

CREATE PROCEDURE GetWatchHistoryBySubscriber(IN in_sub_id INT)
BEGIN
    SELECT s.Title, s.Genre, s.ReleaseYear, w.WatchTime
    FROM WatchHistory w
    JOIN Shows s ON w.ShowID = s.ShowID
    WHERE w.SubscriberID = in_sub_id
    ORDER BY s.Title;
END$$

DELIMITER ;