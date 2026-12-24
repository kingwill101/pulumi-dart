// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificateCertificatePolicyKeyProperty({
  required final pulumi.Input<String> curve,

  /// Is this Certificate Exportable?
  required final pulumi.Input<bool> exportable,

  /// The size of the Key used in the Certificate.
  required final pulumi.Input<int> keySize,

  /// Specifies the Type of Key, for example `RSA`.
  required final pulumi.Input<String> keyType,

  /// Is the key reusable?
  required final pulumi.Input<bool> reuseKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curve': curve,
      'exportable': exportable,
      'keySize': keySize,
      'keyType': keyType,
      'reuseKey': reuseKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curve: pulumi.decodeInput(map['curve'], pulumi.decodeString),
      exportable: pulumi.decodeInput(map['exportable'], pulumi.decodeBool),
      keySize: pulumi.decodeInput(map['keySize'], pulumi.decodeInt),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      reuseKey: pulumi.decodeInput(map['reuseKey'], pulumi.decodeBool),
    );
  }
}
