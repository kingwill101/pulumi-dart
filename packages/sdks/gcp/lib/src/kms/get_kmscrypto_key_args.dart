// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_kmscrypto_key_get_kmscrypto_key_args_doc}
/// Arguments for getKMSCryptoKey.
/// {@endtemplate}
/// {@macro pulumi_kms_get_kmscrypto_key_get_kmscrypto_key_args_doc}
class const GetKMSCryptoKeyArgs({
  /// The `id` of the Google Cloud Platform KeyRing to which the key belongs.
  required final pulumi.Input<String> keyRing,

  /// The CryptoKey's name.
  /// A CryptoKey’s name belonging to the specified Google Cloud Platform KeyRing and match the regular expression `[a-zA-Z0-9_-]{1,63}`
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyRing': keyRing, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyRing: pulumi.decodeInput(map['keyRing'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
