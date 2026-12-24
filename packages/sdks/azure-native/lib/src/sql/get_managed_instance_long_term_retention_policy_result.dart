// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedInstanceLongTermRetentionPolicy.
class const GetManagedInstanceLongTermRetentionPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The BackupStorageAccessTier for the LTR backups
  final String? backupStorageAccessTier,

  /// Resource ID.
  final String? id,

  /// The monthly retention policy for an LTR backup in an ISO 8601 format.
  final String? monthlyRetention,

  /// Resource name.
  final String? name,

  /// Resource type.
  final String? type,

  /// The week of year to take the yearly backup in an ISO 8601 format.
  final int? weekOfYear,

  /// The weekly retention policy for an LTR backup in an ISO 8601 format.
  final String? weeklyRetention,

  /// The yearly retention policy for an LTR backup in an ISO 8601 format.
  final String? yearlyRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backupStorageAccessTier': ?backupStorageAccessTier,
      'id': ?id,
      'monthlyRetention': ?monthlyRetention,
      'name': ?name,
      'type': ?type,
      'weekOfYear': ?weekOfYear,
      'weeklyRetention': ?weeklyRetention,
      'yearlyRetention': ?yearlyRetention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backupStorageAccessTier: pulumi.decodeOptional(
        map['backupStorageAccessTier'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      monthlyRetention: pulumi.decodeOptional(
        map['monthlyRetention'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      weekOfYear: pulumi.decodeOptional(map['weekOfYear'], pulumi.decodeInt),
      weeklyRetention: pulumi.decodeOptional(
        map['weeklyRetention'],
        pulumi.decodeString,
      ),
      yearlyRetention: pulumi.decodeOptional(
        map['yearlyRetention'],
        pulumi.decodeString,
      ),
    );
  }
}
