// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_v1_get_identity_aware_proxy_client_args_doc}
/// Arguments for getIdentityAwareProxyClient.
/// {@endtemplate}
/// {@macro pulumi_iap_v1_get_identity_aware_proxy_client_args_doc}
class const GetIdentityAwareProxyClientArgs({
  required final pulumi.Input<String> brandId,
  required final pulumi.Input<String> identityAwareProxyClientId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brandId': brandId,
      'identityAwareProxyClientId': identityAwareProxyClientId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brandId: pulumi.decodeInput(map['brandId'], pulumi.decodeString),
      identityAwareProxyClientId: pulumi.decodeInput(
        map['identityAwareProxyClientId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
