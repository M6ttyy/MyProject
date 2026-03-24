<?php
function getStars($rating) {
    $stars = round($rating / 2);
    $output ="";

    for ($i = 1; $i <= 5; $i++) {
        if ($i <= $stars) {
            $output .= "★";
        } else {
            $output .= "☆";
        }
    }

    return $output;
}
?>