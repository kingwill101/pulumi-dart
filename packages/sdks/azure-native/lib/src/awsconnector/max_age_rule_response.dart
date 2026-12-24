// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of MaxAgeRule
class const MaxAgeRuleResponse({
  /// Set to true to delete a version's source bundle from Amazon S3 when Elastic Beanstalk deletes the application version.
  final pulumi.Input<bool?>? deleteSourceFromS3,

  /// Specify true to apply the rule, or false to disable it.
  final pulumi.Input<bool?>? enabled,

  /// Specify the number of days to retain an application versions.
  final pulumi.Input<int?>? maxAgeInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteSourceFromS3': ?deleteSourceFromS3,
      'enabled': ?enabled,
      'maxAgeInDays': ?maxAgeInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteSourceFromS3: pulumi.decodeOptionalInput(
        map['deleteSourceFromS3'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxAgeInDays: pulumi.decodeOptionalInput(
        map['maxAgeInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
