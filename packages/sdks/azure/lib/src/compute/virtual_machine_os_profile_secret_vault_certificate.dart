// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineOsProfileSecretVaultCertificate({
  /// (Required, on windows machines) Specifies the certificate store on the Virtual Machine where the certificate should be added to, such as `My`.
  final pulumi.Input<String?>? certificateStore,

  /// The ID of the Key Vault Secret. Stored secret is the Base64 encoding of a JSON Object that which is encoded in UTF-8 of which the contents need to be:
  ///
  /// ```json
  /// {
  /// "data":"<Base64-encoded-certificate>",
  /// "dataType":"pfx",
  /// "password":"<pfx-file-password>"
  /// }
  /// ```
  ///
  /// &gt; **NOTE:** If your certificate is stored in Azure Key Vault - this can be sourced from the `secretId` property on the `azure.keyvault.Certificate` resource.
  required final pulumi.Input<String> certificateUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateStore': ?certificateStore,
      'certificateUrl': certificateUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateStore: pulumi.decodeOptionalInput(
        map['certificateStore'],
        pulumi.decodeString,
      ),
      certificateUrl: pulumi.decodeInput(
        map['certificateUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
