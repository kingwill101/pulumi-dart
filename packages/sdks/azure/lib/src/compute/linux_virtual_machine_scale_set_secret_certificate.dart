// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinuxVirtualMachineScaleSetSecretCertificate({
  /// The Secret URL of a Key Vault Certificate.
  ///
  /// &gt; **Note:** This can be sourced from the `secretId` field within the `azure.keyvault.Certificate` Resource.
  ///
  /// &gt; **Note:** The certificate must have been uploaded/created in PFX format, PEM certificates are not currently supported by Azure.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(url: pulumi.decodeInput(map['url'], pulumi.decodeString));
  }
}
