function last_date_of_month(){
    var currentDate = new Date();
    currentDate.setMonth(currentDate.getMonth() + 1);
    currentDate.setDate(0);
    var lastDayOfMonth = currentDate.toISOString().slice(0, 10);
    return lastDayOfMonth;
}

function first_date_of_month() {
    var currentDate = new Date();
    currentDate.setDate(1);
    var firstDayOfMonth = currentDate.toISOString().slice(0, 10);
    return firstDayOfMonth;
}