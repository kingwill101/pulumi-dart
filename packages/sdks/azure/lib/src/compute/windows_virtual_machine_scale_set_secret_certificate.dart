// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineScaleSetSecretCertificate({
  /// The certificate store on the Virtual Machine where the certificate should be added.
  required final pulumi.Input<String> store,

  /// The Secret URL of a Key Vault Certificate.
  ///
  /// &gt; **Note:** This can be sourced from the `secretId` field within the `azure.keyvault.Certificate` Resource.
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
