// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_core_network_policy_attachment_core_network_policy_attachment_args_doc}
/// The set of arguments for CoreNetworkPolicyAttachment.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_core_network_policy_attachment_core_network_policy_attachment_args_doc}
class const CoreNetworkPolicyAttachmentArgs({
  /// ID of the core network that a policy will be attached to and made `LIVE`.
  required final pulumi.Input<String> coreNetworkId,

  /// Policy document for creating a core network. Note that updating this argument will result in the new policy document version being set as the `LATEST` and `LIVE` policy document. Refer to the [Core network policies documentation](https://docs.aws.amazon.com/network-manager/latest/cloudwan/cloudwan-policy-change-sets.html) for more information.
  required final pulumi.Input<String> policyDocument,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkId': coreNetworkId,
      'policyDocument': policyDocument,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      policyDocument: pulumi.decodeInput(
        map['policyDocument'],
        pulumi.decodeString,
      ),
    );
  }
}
