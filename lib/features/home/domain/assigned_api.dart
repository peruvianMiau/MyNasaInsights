enum AssignedApi {
  apod('APOD (Astronomy Picture of the Day)'),
  marsRoverPhotos('Mars Rover Photos');

  final String displayName;
  const AssignedApi(this.displayName);
}

class AssignedApiResult {
  final int lastDigit;
  final AssignedApi api;

  const AssignedApiResult({required this.lastDigit, required this.api});

  String get message {
    final String parity = lastDigit.isOdd ? 'odd' : 'even';
    return 'Last digit: $lastDigit ($parity) → ${api.displayName}';
  }
}
