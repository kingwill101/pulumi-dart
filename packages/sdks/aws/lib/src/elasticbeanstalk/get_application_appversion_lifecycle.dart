// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationAppversionLifecycle({
  /// Specifies whether delete a version's source bundle from S3 when the application version is deleted.
  required final pulumi.Input<bool> deleteSourceFromS3,

  /// Number of days to retain an application version.
  required final pulumi.Input<int> maxAgeInDays,

  /// Maximum number of application versions to retain.
  required final pulumi.Input<int> maxCount,

  /// ARN of an IAM service role under which the application version is deleted.  Elastic Beanstalk must have permission to assume this role.
  required final pulumi.Input<String> serviceRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteSourceFromS3': deleteSourceFromS3,
      'maxAgeInDays': maxAgeInDays,
      'maxCount': maxCount,
      'serviceRole': serviceRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteSourceFromS3: pulumi.decodeInput(
        map['deleteSourceFromS3'],
        pulumi.decodeBool,
      ),
      maxAgeInDays: pulumi.decodeInput(map['maxAgeInDays'], pulumi.decodeInt),
      maxCount: pulumi.decodeInput(map['maxCount'], pulumi.decodeInt),
      serviceRole: pulumi.decodeInput(map['serviceRole'], pulumi.decodeString),
    );
  }
}
