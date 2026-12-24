// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering InstanceTrustProviderAttachment resources.
class const InstanceTrustProviderAttachmentState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the Verified Access instance to attach the Trust Provider to.
  final pulumi.Input<String?>? verifiedaccessInstanceId,

  /// ID of the Verified Access trust provider.
  final pulumi.Input<String?>? verifiedaccessTrustProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'verifiedaccessInstanceId': ?verifiedaccessInstanceId,
      'verifiedaccessTrustProviderId': ?verifiedaccessTrustProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      verifiedaccessInstanceId: pulumi.decodeOptionalInput(
        map['verifiedaccessInstanceId'],
        pulumi.decodeString,
      ),
      verifiedaccessTrustProviderId: pulumi.decodeOptionalInput(
        map['verifiedaccessTrustProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
