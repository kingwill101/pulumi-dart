// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkgroupConfigurationQueryResultsS3AccessGrantsConfiguration({
  /// The authentication type used for Amazon S3 access grants. Currently, only `DIRECTORY_IDENTITY` is supported.
  required final pulumi.Input<String> authenticationType,

  /// When enabled, appends the user ID as an Amazon S3 path prefix to the query result output location. Defaults to `false`.
  final pulumi.Input<bool?>? createUserLevelPrefix,

  /// Specifies whether Amazon S3 access grants are enabled for query results.
  required final pulumi.Input<bool> enableS3AccessGrants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'createUserLevelPrefix': ?createUserLevelPrefix,
      'enableS3AccessGrants': enableS3AccessGrants,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      createUserLevelPrefix: pulumi.decodeOptionalInput(
        map['createUserLevelPrefix'],
        pulumi.decodeBool,
      ),
      enableS3AccessGrants: pulumi.decodeInput(
        map['enableS3AccessGrants'],
        pulumi.decodeBool,
      ),
    );
  }
}
