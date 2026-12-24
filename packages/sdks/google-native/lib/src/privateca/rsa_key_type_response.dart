// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an RSA key that may be used in a Certificate issued from a CaPool.
class const RsaKeyTypeResponse({
  /// Optional. The maximum allowed RSA modulus size (inclusive), in bits. If this is not set, or if set to zero, the service will not enforce an explicit upper bound on RSA modulus sizes.
  required final pulumi.Input<String> maxModulusSize,

  /// Optional. The minimum allowed RSA modulus size (inclusive), in bits. If this is not set, or if set to zero, the service-level min RSA modulus size will continue to apply.
  required final pulumi.Input<String> minModulusSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxModulusSize': maxModulusSize,
      'minModulusSize': minModulusSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxModulusSize: pulumi.decodeInput(
        map['maxModulusSize'],
        pulumi.decodeString,
      ),
      minModulusSize: pulumi.decodeInput(
        map['minModulusSize'],
        pulumi.decodeString,
      ),
    );
  }
}
