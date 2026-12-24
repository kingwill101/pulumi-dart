// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfigGcpSecretManagerCertificateConfig({
  /// URI for the secret that hosts a certificate. Must be in the format `projects/PROJECT_NUM/secrets/SECRET_NAME/versions/VERSION_OR_LATEST`.
  ///
  /// Example:
  required final pulumi.Input<String> secretUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretUri': secretUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretUri: pulumi.decodeInput(map['secretUri'], pulumi.decodeString),
    );
  }
}
