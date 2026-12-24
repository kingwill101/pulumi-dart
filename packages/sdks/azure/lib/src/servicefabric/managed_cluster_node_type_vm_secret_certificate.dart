// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedClusterNodeTypeVmSecretCertificate({
  /// The certificate store on the Virtual Machine to which the certificate should be added.
  required final pulumi.Input<String> store,

  /// The URL of a certificate that has been uploaded to Key Vault as a secret
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'store': store, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      store: pulumi.decodeInput(map['store'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
