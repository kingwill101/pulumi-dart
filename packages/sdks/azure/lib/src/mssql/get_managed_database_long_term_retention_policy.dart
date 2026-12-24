// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDatabaseLongTermRetentionPolicy({
  required final pulumi.Input<bool> immutableBackupsEnabled,

  /// The monthly retention policy for an LTR backup in an ISO 8601 format.
  required final pulumi.Input<String> monthlyRetention,

  /// The week of year to take the yearly backup.
  required final pulumi.Input<int> weekOfYear,

  /// The weekly retention policy for an LTR backup in an ISO 8601 format.
  required final pulumi.Input<String> weeklyRetention,

  /// The yearly retention policy for an LTR backup in an ISO 8601 format.
  required final pulumi.Input<String> yearlyRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'immutableBackupsEnabled': immutableBackupsEnabled,
      'monthlyRetention': monthlyRetention,
      'weekOfYear': weekOfYear,
      'weeklyRetention': weeklyRetention,
      'yearlyRetention': yearlyRetention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immutableBackupsEnabled: pulumi.decodeInput(
        map['immutableBackupsEnabled'],
        pulumi.decodeBool,
      ),
      monthlyRetention: pulumi.decodeInput(
        map['monthlyRetention'],
        pulumi.decodeString,
      ),
      weekOfYear: pulumi.decodeInput(map['weekOfYear'], pulumi.decodeInt),
      weeklyRetention: pulumi.decodeInput(
        map['weeklyRetention'],
        pulumi.decodeString,
      ),
      yearlyRetention: pulumi.decodeInput(
        map['yearlyRetention'],
        pulumi.decodeString,
      ),
    );
  }
}
