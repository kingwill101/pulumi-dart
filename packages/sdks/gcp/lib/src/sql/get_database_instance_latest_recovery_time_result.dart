// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabaseInstanceLatestRecoveryTime.
class const GetDatabaseInstanceLatestRecoveryTimeResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the instance.
  final String? instance,

  /// Timestamp, identifies the latest recovery time of the source instance.
  final String? latestRecoveryTime,

  /// The ID of the project in which the resource belongs.
  final String? project,
  final String? sourceInstanceDeletionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'instance': ?instance,
      'latestRecoveryTime': ?latestRecoveryTime,
      'project': ?project,
      'sourceInstanceDeletionTime': ?sourceInstanceDeletionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      latestRecoveryTime: pulumi.decodeOptional(
        map['latestRecoveryTime'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      sourceInstanceDeletionTime: pulumi.decodeOptional(
        map['sourceInstanceDeletionTime'],
        pulumi.decodeString,
      ),
    );
  }
}
