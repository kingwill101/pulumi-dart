// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointMysqlSettings({
  /// Script to run immediately after AWS DMS connects to the endpoint.
  final pulumi.Input<String?>? afterConnectScript,

  /// Authentication method to use. Valid values: `password`, `iam`.
  final pulumi.Input<String?>? authenticationMethod,

  /// Whether to clean and recreate table metadata information on the replication instance when a mismatch occurs.
  final pulumi.Input<bool?>? cleanSourceMetadataOnMismatch,

  /// Time interval to check the binary log for new changes/events when the database is idle. Default is `5`.
  final pulumi.Input<int?>? eventsPollInterval,

  /// Client statement timeout (in seconds) for a MySQL source endpoint.
  final pulumi.Input<int?>? executeTimeout,

  /// Maximum size (in KB) of any `.csv` file used to transfer data to a MySQL-compatible database.
  final pulumi.Input<int?>? maxFileSize,

  /// Number of threads to use to load the data into the MySQL-compatible target database.
  final pulumi.Input<int?>? parallelLoadThreads,

  /// Time zone for the source MySQL database.
  final pulumi.Input<String?>? serverTimezone,

  /// ARN of the IAM role to authenticate when connecting to the endpoint.
  final pulumi.Input<String?>? serviceAccessRoleArn,

  /// Where to migrate source tables on the target. Valid values are `specific-database` and `multiple-databases`.
  final pulumi.Input<String?>? targetDbType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterConnectScript': ?afterConnectScript,
      'authenticationMethod': ?authenticationMethod,
      'cleanSourceMetadataOnMismatch': ?cleanSourceMetadataOnMismatch,
      'eventsPollInterval': ?eventsPollInterval,
      'executeTimeout': ?executeTimeout,
      'maxFileSize': ?maxFileSize,
      'parallelLoadThreads': ?parallelLoadThreads,
      'serverTimezone': ?serverTimezone,
      'serviceAccessRoleArn': ?serviceAccessRoleArn,
      'targetDbType': ?targetDbType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterConnectScript: pulumi.decodeOptionalInput(
        map['afterConnectScript'],
        pulumi.decodeString,
      ),
      authenticationMethod: pulumi.decodeOptionalInput(
        map['authenticationMethod'],
        pulumi.decodeString,
      ),
      cleanSourceMetadataOnMismatch: pulumi.decodeOptionalInput(
        map['cleanSourceMetadataOnMismatch'],
        pulumi.decodeBool,
      ),
      eventsPollInterval: pulumi.decodeOptionalInput(
        map['eventsPollInterval'],
        pulumi.decodeInt,
      ),
      executeTimeout: pulumi.decodeOptionalInput(
        map['executeTimeout'],
        pulumi.decodeInt,
      ),
      maxFileSize: pulumi.decodeOptionalInput(
        map['maxFileSize'],
        pulumi.decodeInt,
      ),
      parallelLoadThreads: pulumi.decodeOptionalInput(
        map['parallelLoadThreads'],
        pulumi.decodeInt,
      ),
      serverTimezone: pulumi.decodeOptionalInput(
        map['serverTimezone'],
        pulumi.decodeString,
      ),
      serviceAccessRoleArn: pulumi.decodeOptionalInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      targetDbType: pulumi.decodeOptionalInput(
        map['targetDbType'],
        pulumi.decodeString,
      ),
    );
  }
}
