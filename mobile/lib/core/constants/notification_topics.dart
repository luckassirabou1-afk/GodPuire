class NotificationTopics {
  static const String allUsers = 'all_users';

  static const String pastors = 'pastors';

  static const String treasurers = 'treasurers';

  static const String deacons = 'deacons';

  static const String members = 'members';

  static String churchTopic(String churchId) {
    return 'church_$churchId';
  }
}
