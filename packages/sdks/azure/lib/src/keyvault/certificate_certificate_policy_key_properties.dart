// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificatePolicyKeyProperties({
  /// Specifies the curve to use when creating an `EC` key. Possible values are `P-256`, `P-256K`, `P-384`, and `P-521`. This field will be required in a future release if `keyType` is `EC` or `EC-HSM`.
  final pulumi.Input<String?>? curve,

  /// Is this certificate exportable?
  required final pulumi.Input<bool> exportable,

  /// The size of the key used in the certificate. Possible values include `2048`, `3072`, and `4096` for `RSA` keys, or `256`, `384`, and `521` for `EC` keys. This property is required when using RSA keys.
  final pulumi.Input<int?>? keySize,

  /// Specifies the type of key. Possible values are `EC`, `EC-HSM`, `RSA`, `RSA-HSM` and `oct`.
  required final pulumi.Input<String> keyType,

  /// Is the key reusable?
  required final pulumi.Input<bool> reuseKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curve': ?curve,
      'exportable': exportable,
      'keySize': ?keySize,
      'keyType': keyType,
      'reuseKey': reuseKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curve: pulumi.decodeOptionalInput(map['curve'], pulumi.decodeString),
      exportable: pulumi.decodeInput(map['exportable'], pulumi.decodeBool),
      keySize: pulumi.decodeOptionalInput(map['keySize'], pulumi.decodeInt),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      reuseKey: pulumi.decodeInput(map['reuseKey'], pulumi.decodeBool),
    );
  }
}
