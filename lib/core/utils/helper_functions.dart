class HelperFunctions {
  const HelperFunctions._();

  static bool isEventEnded(String? startDate) {
    if (startDate == null || startDate.isEmpty) return true;

    try {
      final eventDate = DateTime.parse(startDate);
      return eventDate.isBefore(DateTime.now());
    } catch (_) {
      return true;
    }
  }

  static bool isEventUpcoming(String? startDate) {
    if (startDate == null || startDate.isEmpty) return false;

    try {
      final eventDate = DateTime.parse(startDate);
      return eventDate.isAfter(DateTime.now());
    } catch (_) {
      return false;
    }
  }

  static String formatDate(String? dateString, {String fallback = ''}) {
    if (dateString == null || dateString.isEmpty) return fallback;

    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (_) {
      return fallback;
    }
  }

  static String timeAgo(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';

    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays > 365) {
        return '${(difference.inDays / 365).floor()} years ago';
      } else if (difference.inDays > 30) {
        return '${(difference.inDays / 30).floor()} months ago';
      } else if (difference.inDays > 0) {
        return '${difference.inDays} days ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} hours ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes} minutes ago';
      } else {
        return 'Just now';
      }
    } catch (_) {
      return '';
    }
  }
}
