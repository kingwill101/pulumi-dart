// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshiftserverless_get_credentials_get_credentials_args_doc}
/// Arguments for getCredentials.
/// {@endtemplate}
/// {@macro pulumi_redshiftserverless_get_credentials_get_credentials_args_doc}
class const GetCredentialsArgs({
  /// The name of the database to get temporary authorization to log on to.
  final pulumi.Input<String?>? dbName,

  /// The number of seconds until the returned temporary password expires. The minimum is 900 seconds, and the maximum is 3600 seconds.
  final pulumi.Input<int?>? durationSeconds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the workgroup associated with the database.
  required final pulumi.Input<String> workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbName': ?dbName,
      'durationSeconds': ?durationSeconds,
      'region': ?region,
      'workgroupName': workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
      durationSeconds: pulumi.decodeOptionalInput(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workgroupName: pulumi.decodeInput(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
