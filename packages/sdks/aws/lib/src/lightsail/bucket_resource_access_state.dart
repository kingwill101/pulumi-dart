// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BucketResourceAccess resources.
class const BucketResourceAccessState({
  /// Name of the bucket to grant access to.
  final pulumi.Input<String?>? bucketName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the resource to grant bucket access.
  final pulumi.Input<String?>? resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'region': ?region,
      'resourceName': ?resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
