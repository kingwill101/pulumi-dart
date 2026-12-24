// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterSso({
  /// The OIDC client ID for the cluster SSO configuration.
  ///
  /// This resource supports customized create timeouts. The default timeout is 30 minutes.
  final pulumi.Input<String?>? clientId,

  /// Boolean flag indicating whether SSO is enabled as an authentication method for the cluster.
  required final pulumi.Input<bool> enabled,

  /// The OIDC issuer URL for the cluster SSO configuration.
  final pulumi.Input<String?>? issuerUrl,

  /// Boolean flag indicating whether SSO is required as the only authentication method for the cluster. When `true`, `kubeConfig` is empty because token credentials cannot be issued for the cluster. Default: `false`
  final pulumi.Input<bool?>? required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'enabled': enabled,
      'issuerUrl': ?issuerUrl,
      'required': ?required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      issuerUrl: pulumi.decodeOptionalInput(
        map['issuerUrl'],
        pulumi.decodeString,
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
    );
  }
}
