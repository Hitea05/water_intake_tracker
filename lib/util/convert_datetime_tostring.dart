String convertDateTimeToString(DateTime dateTime) {
  String day = dateTime.day.toString();
  String month = dateTime.month.toString();
  String year = dateTime.year.toString();

  if (month.length == 1) {
    month = '0$month';
  }
  if (day.length == 1) {
    day = '0$day';
  }
  return year + month + day;
}
