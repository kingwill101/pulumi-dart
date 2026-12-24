// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsS3BucketPolicy
class const AwsS3BucketPolicyPropertiesResponse({
  /// &lt;p&gt;The bucket policy as a JSON document.&lt;/p&gt;
  final pulumi.Input<String?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': ?policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
    );
  }
}
