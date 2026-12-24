// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabase.
class const GetDatabaseResult({
  /// ARN that uniquely identifies this database.
  final String? arn,

  /// Creation time of database.
  final String? createdTime,

  /// ARN of the KMS key used to encrypt the data stored in the database.
  final String? kmsKeyId,

  /// Last time database was updated.
  final String? lastUpdatedTime,
  final String? name,
  final String? region,

  /// Total number of tables in the Timestream database.
  final int? tableCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdTime': ?createdTime,
      'kmsKeyId': ?kmsKeyId,
      'lastUpdatedTime': ?lastUpdatedTime,
      'name': ?name,
      'region': ?region,
      'tableCount': ?tableCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      lastUpdatedTime: pulumi.decodeOptional(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tableCount: pulumi.decodeOptional(map['tableCount'], pulumi.decodeInt),
    );
  }
}
