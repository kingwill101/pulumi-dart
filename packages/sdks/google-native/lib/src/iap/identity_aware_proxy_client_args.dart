// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_v1_identity_aware_proxy_client_args_doc}
/// The set of arguments for IdentityAwareProxyClient.
/// {@endtemplate}
/// {@macro pulumi_iap_v1_identity_aware_proxy_client_args_doc}
class const IdentityAwareProxyClientArgs({
  required final pulumi.Input<String> brandId,

  /// Human-friendly name given to the OAuth client.
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brandId': brandId,
      'displayName': ?displayName,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brandId: pulumi.decodeInput(map['brandId'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
