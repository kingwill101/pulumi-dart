// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineOsProfileWindowsConfigWinrm({
  /// The ID of the Key Vault Secret which contains the encrypted Certificate which should be installed on the Virtual Machine. This certificate must also be specified in the `vaultCertificates` block within the `osProfileSecrets` block.
  ///
  /// &gt; **NOTE:** This can be sourced from the `secretId` field on the `azure.keyvault.Certificate` resource.
  final pulumi.Input<String?>? certificateUrl,

  /// Specifies the protocol of listener. Possible values are `HTTP` or `HTTPS`.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateUrl': ?certificateUrl,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateUrl: pulumi.decodeOptionalInput(
        map['certificateUrl'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
