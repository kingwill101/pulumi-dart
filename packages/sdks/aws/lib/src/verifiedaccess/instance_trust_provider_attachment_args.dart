// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_verifiedaccess_instance_trust_provider_attachment_instance_trust_provider_attachment_args_doc}
/// The set of arguments for InstanceTrustProviderAttachment.
/// {@endtemplate}
/// {@macro pulumi_verifiedaccess_instance_trust_provider_attachment_instance_trust_provider_attachment_args_doc}
class const InstanceTrustProviderAttachmentArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the Verified Access instance to attach the Trust Provider to.
  required final pulumi.Input<String> verifiedaccessInstanceId,

  /// ID of the Verified Access trust provider.
  required final pulumi.Input<String> verifiedaccessTrustProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'verifiedaccessInstanceId': verifiedaccessInstanceId,
      'verifiedaccessTrustProviderId': verifiedaccessTrustProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      verifiedaccessInstanceId: pulumi.decodeInput(
        map['verifiedaccessInstanceId'],
        pulumi.decodeString,
      ),
      verifiedaccessTrustProviderId: pulumi.decodeInput(
        map['verifiedaccessTrustProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
