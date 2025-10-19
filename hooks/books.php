<?php
// hooks/books.php - Enhanced version with book counts

function books_init(&$options, $memberInfo, &$args) {
    // Add category filtering
    if(isset($_GET['category']) && $_GET['category'] != '') {
        $selectedCategory = makeSafe($_GET['category']);
        
        // Modify the query to filter by category
        if($options->QueryWhere == '') {
            $options->QueryWhere = "WHERE `Types1`.`Name` = '$selectedCategory'";
        } else {
            $options->QueryWhere .= " AND `Types1`.`Name` = '$selectedCategory'";
        }
    }
    
    return TRUE;
}

function books_header($contentType, $memberInfo, &$args) {
    // Only show category buttons in table view
    if($contentType != 'tableview') {
        return '';
    }
    
    $headerCode = '<%%HEADER%%>';
    
    // Add category navigation with book counts
    $headerCode .= '
    <div class="panel panel-info" style="margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
        <div class="panel-heading" style="background: linear-gradient(45deg, #3498db, #2980b9); color: white;">
            <h4 class="panel-title" style="margin: 0; font-weight: bold;">
                <i class="glyphicon glyphicon-book" style="margin-right: 10px;"></i>
                Book Categories
            </h4>
        </div>
        <div class="panel-body" style="padding: 20px; background-color: #f8f9fa;">
            <div class="category-buttons" style="text-align: center;">';
    
    // Get all book types with counts
    $typesQuery = "SELECT t.Name, COUNT(b.id) as book_count 
                   FROM Types t 
                   LEFT JOIN books b ON t.id = b.Book_Type 
                   GROUP BY t.id, t.Name 
                   HAVING book_count > 0 
                   ORDER BY t.Name";
    $typesResult = sql($typesQuery, $eo);
    
    // Get total book count for "Show All"
    $totalQuery = "SELECT COUNT(*) as total FROM books";
    $totalResult = sql($totalQuery, $eo);
    $totalRow = db_fetch_assoc($totalResult);
    $totalBooks = $totalRow['total'];
    
    // Add "Show All" button with count
    $allClass = (!isset($_GET['category']) || $_GET['category'] == '') ? 'btn-success' : 'btn-default';
    $headerCode .= '<a href="books_view.php" class="btn ' . $allClass . ' category-btn" style="margin: 5px; padding: 10px 20px; border-radius: 25px; font-weight: bold; min-width: 140px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
        <i class="glyphicon glyphicon-list"></i> Show All
        <br><small>(' . $totalBooks . ' books)</small>
    </a>';
    
    // Add category buttons with counts
    while($typeRow = db_fetch_assoc($typesResult)) {
        $categoryName = $typeRow['Name'];
        $bookCount = $typeRow['book_count'];
        $isSelected = (isset($_GET['category']) && $_GET['category'] == $categoryName);
        $btnClass = $isSelected ? 'btn-primary' : 'btn-default';
        
        // Add icons for different categories
        $icon = 'glyphicon-book';
        switch(strtolower($categoryName)) {
            case 'novel':
            case 'novels':
                $icon = 'glyphicon-book';
                break;
            case 'horror':
                $icon = 'glyphicon-fire';
                break;
            case 'mystery':
                $icon = 'glyphicon-search';
                break;
            case 'history':
                $icon = 'glyphicon-time';
                break;
            case 'science fiction':
            case 'science':
                $icon = 'glyphicon-globe';
                break;
            case 'short story':
                $icon = 'glyphicon-file';
                break;
            default:
                $icon = 'glyphicon-book';
        }
        
        $headerCode .= '<a href="books_view.php?category=' . urlencode($categoryName) . '" class="btn ' . $btnClass . ' category-btn" style="margin: 5px; padding: 10px 20px; border-radius: 25px; font-weight: bold; min-width: 140px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
            <i class="' . $icon . '"></i> ' . html_attr($categoryName) . '
            <br><small>(' . $bookCount . ' books)</small>
        </a>';
    }
    
    $headerCode .= '
            </div>
        </div>
    </div>
    
    <style>
    .category-btn {
        position: relative;
        overflow: hidden;
        transition: all 0.3s ease;
    }
    
    .category-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(0,0,0,0.3) !important;
    }
    
    .category-btn:before {
        content: "";
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }
    
    .category-btn:hover:before {
        left: 100%;
    }
    
    .btn-success.category-btn {
        background: linear-gradient(45deg, #27ae60, #2ecc71);
        border: none;
        color: white;
    }
    
    .btn-primary.category-btn {
        background: linear-gradient(45deg, #3498db, #2980b9);
        border: none;
        color: white;
    }
    
    .btn-default.category-btn {
        background: linear-gradient(45deg, #ecf0f1, #bdc3c7);
        border: 1px solid #95a5a6;
        color: #2c3e50;
    }
    
    .category-btn small {
        font-size: 10px;
        opacity: 0.8;
    }
    
    .panel-info .panel-heading {
        border-bottom: 3px solid #2980b9;
    }
    
    @media (max-width: 768px) {
        .category-btn {
            min-width: 120px;
            margin: 3px !important;
            padding: 8px 15px !important;
        }
    }
    </style>';
    
    return $headerCode;
}

function books_footer($contentType, $memberInfo, &$args) {
    return FALSE; // Use default footer
}

function books_before_insert(&$data, $memberInfo, &$args){
    return TRUE;
}

function books_after_insert($data, $memberInfo, &$args){
    return TRUE;
}

function books_before_update(&$data, $memberInfo, &$args){
    return TRUE;
}

function books_after_update($data, $memberInfo, &$args){
    return TRUE;
}

function books_before_delete($selectedID, &$skipChecks, $memberInfo, &$args){
    return TRUE;
}

function books_after_delete($selectedID, $memberInfo, &$args){

}

function books_dv($selectedID, $memberInfo, &$html, &$args){

}

function books_csv($query, $memberInfo, &$args){
    return $query;
}

function books_batch_actions(&$args){
    return array();
}
?>