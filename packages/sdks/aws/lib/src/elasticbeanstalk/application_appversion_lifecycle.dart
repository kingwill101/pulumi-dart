// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationAppversionLifecycle({
  /// Set to `true` to delete a version's source bundle from S3 when the application version is deleted.
  final pulumi.Input<bool?>? deleteSourceFromS3,

  /// The number of days to retain an application version ('max_age_in_days' and 'max_count' cannot be enabled simultaneously.).
  final pulumi.Input<int?>? maxAgeInDays,

  /// The maximum number of application versions to retain ('max_age_in_days' and 'max_count' cannot be enabled simultaneously.).
  final pulumi.Input<int?>? maxCount,

  /// The ARN of an IAM service role under which the application version is deleted.  Elastic Beanstalk must have permission to assume this role.
  required final pulumi.Input<String> serviceRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteSourceFromS3': ?deleteSourceFromS3,
      'maxAgeInDays': ?maxAgeInDays,
      'maxCount': ?maxCount,
      'serviceRole': serviceRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteSourceFromS3: pulumi.decodeOptionalInput(
        map['deleteSourceFromS3'],
        pulumi.decodeBool,
      ),
      maxAgeInDays: pulumi.decodeOptionalInput(
        map['maxAgeInDays'],
        pulumi.decodeInt,
      ),
      maxCount: pulumi.decodeOptionalInput(map['maxCount'], pulumi.decodeInt),
      serviceRole: pulumi.decodeInput(map['serviceRole'], pulumi.decodeString),
    );
  }
}
