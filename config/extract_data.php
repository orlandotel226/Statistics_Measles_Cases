<?php
    header('Content-Type: application/json');

    require 'connection.php';

    $conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);

    if ($conn->connect_error) {
        http_response_code(500);
        echo json_encode(["error" => "Database connection failed"]);
        exit;
    }

    $startDate = $_GET['startDate'] ?? null;
    $endDate = $_GET['endDate'] ?? null;
    $state = $_GET['state'] ?? null;

    if ($startDate) {
        $dateStartObj = DateTime::createFromFormat('Y-m-d', $startDate);
        if(!$dateStartObj || $dateStartObj->format('Y-m-d') !== $startDate){
            http_response_code(400);
            echo json_encode(["error" => "Invalid start date format"]);
            exit;
        }
    }

    if ($endDate) {
        $dateEndObj = DateTime::createFromFormat('Y-m-d', $endDate);
        if(!$dateEndObj || $dateEndObj->format('Y-m-d') !== $endDate){
            http_response_code(400);
            echo json_encode(["error" => "Invalid end date format"]);
            exit;
        }
    }

    if ($startDate && $endDate && $startDate > $endDate) {
        http_response_code(400);
        echo json_encode(["error" => "Invalid date range"]);
        exit;
}

    

    $sql = "SELECT State, report_date, SUM(confirm_cases) AS total_confirmed,
                                SUM(confirm_suspected) AS total_suspected
                                FROM Measles_Cases WHERE 1=1";

    
    $params = [];
    $types = "";

    if(!empty($startDate) && !empty($endDate)){
        $sql .= " AND report_date BETWEEN ? AND ?";
        $params[] = $startDate;
        $params[] = $endDate;
        $types .= "ss";
    }

    if(!empty($state)){
        $sql .= " AND State = ?";
        $params[] = $state;
        $types .= "s";
    }

        $sql .= " GROUP BY State, report_date ORDER BY report_date ASC";

        $stmt = $conn->prepare($sql);

        if (!$stmt) {
            echo json_encode(["error" => "SQL prepare failed"]);
            exit;
        }

        if (!empty($params)) {
            $stmt->bind_param($types, ...$params);
        }

        if (!$stmt->execute()) {
            echo json_encode(["error" => "SQL execute failed"]);
            exit;
        }

        $result = $stmt->get_result();

        $dates = [];
        $confirmed = [];
        $suspected = [];
        $list_states = [];

        while ($row = $result->fetch_assoc()) {
            $dates[] = $row['report_date'];
            $confirmed[] = (int)$row['total_confirmed'];
            $suspected[] = (int)$row['total_suspected'];
            $list_states[] = $row['State'];
    }


    echo json_encode([
        "dates" => $dates,
        "confirmed" => $confirmed,
        "suspected" => $suspected,
        "state" => $state,
        "list_states" => $list_states
    ]);

    $stmt->close();
    $conn->close();
?>