// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTargetGroupJobTarget({
  /// The name of the MS SQL Database.
  ///
  /// &gt; **Note:** This cannot be set in combination with `elasticPoolName`.
  final pulumi.Input<String?>? databaseName,

  /// The name of the MS SQL Elastic Pool.
  ///
  /// &gt; **Note:** This cannot be set in combination with `databaseName`.
  final pulumi.Input<String?>? elasticPoolName,

  /// The ID of the job credential to use during execution of jobs.
  ///
  /// &gt; **Note:** This is required when `membershipType` is `Include`, unless `databaseName` is set or the target resource is configured to use a managed identity for authentication.
  final pulumi.Input<String?>? jobCredentialId,

  /// The membership type for this job target. Possible values are `Include` and `Exclude`. Defaults to `Include`.
  final pulumi.Input<String?>? membershipType,

  /// The name of the MS SQL Server.
  required final pulumi.Input<String> serverName,

  /// The job target type. This value is computed based on `serverName`, `databaseName`, and `elasticPoolName`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'elasticPoolName': ?elasticPoolName,
      'jobCredentialId': ?jobCredentialId,
      'membershipType': ?membershipType,
      'serverName': serverName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      elasticPoolName: pulumi.decodeOptionalInput(
        map['elasticPoolName'],
        pulumi.decodeString,
      ),
      jobCredentialId: pulumi.decodeOptionalInput(
        map['jobCredentialId'],
        pulumi.decodeString,
      ),
      membershipType: pulumi.decodeOptionalInput(
        map['membershipType'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
