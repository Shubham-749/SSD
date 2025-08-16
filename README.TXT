Steps to Execute the Scripts

Each question has been implemented as a separate SQL file:

q1.sql → Procedure for Q1 (ListAllSubscribers)

q2.sql → Procedure for Q2 (GetWatchHistoryBySubscriber)

q3.sql → Procedure for Q3 (AddSubscriberIfNotExists)

q4.sql → Procedure for Q4 (SendWatchTimeReport)

q5.sql → Procedure for Q5 (PrintAllSubscribersHistory)

Execution Order

Run the scripts in this order:

SOURCE q1.sql;
SOURCE q2.sql;
SOURCE q3.sql;
SOURCE q4.sql;
SOURCE q5.sql;

Testing Each Procedure

Q1 – ListAllSubscribers

CALL ListAllSubscribers();

Q2 – GetWatchHistoryBySubscriber

CALL GetWatchHistoryBySubscriber(1);

Q3 – AddSubscriberIfNotExists

CALL AddSubscriberIfNotExists('Alice Johnson');

Q4 – SendWatchTimeReport

CALL SendWatchTimeReport();

Q5 – PrintAllSubscribersHistory

CALL PrintAllSubscribersHistory();

Assumptions Made

Q1 (ListAllSubscribers)
    Cursor used to fetch subscriber names.
    Since multiple SELECTs in loops may not return all results properly, results were inserted into a temporary table and returned together.

Q4 (SendWatchTimeReport)
    Requirement was to internally call GetWatchHistoryBySubscriber() for all subscribers who have watched something.
    To avoid scattered multiple result sets, results are collected in a temporary table and returned as one consolidated report.

Q5 (PrintAllSubscribersHistory)
    Loops through all subscribers, even those without watch history.
    Implemented using a LEFT JOIN and temporary table to ensure subscribers with no history are included in the output.

Github - https://github.com/Shubham-749/SSD