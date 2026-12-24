// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_key_attribute_key_modes_of_use.dart';

class const KeyKeyAttribute({
  /// Key algorithm to be use during creation of an AWS Payment Cryptography key.
  required final pulumi.Input<String> keyAlgorithm,

  /// Type of AWS Payment Cryptography key to create.
  required final pulumi.Input<String> keyClass,

  /// List of cryptographic operations that you can perform using the key.
  final pulumi.Input<List<KeyKeyAttributeKeyModesOfUse>?>? keyModesOfUses,

  /// Cryptographic usage of an AWS Payment Cryptography key as defined in section A.5.2 of the TR-31 spec.
  required final pulumi.Input<String> keyUsage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyAlgorithm': keyAlgorithm,
      'keyClass': keyClass,
      'keyModesOfUses':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeyKeyAttributeKeyModesOfUse>,
            List<Map<String, dynamic>>
          >(
            keyModesOfUses,
            (value) =>
                pulumi.Input.encodeList<
                  KeyKeyAttributeKeyModesOfUse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyUsage': keyUsage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyAlgorithm: pulumi.decodeInput(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      keyClass: pulumi.decodeInput(map['keyClass'], pulumi.decodeString),
      keyModesOfUses: pulumi.decodeOptionalInput(
        map['keyModesOfUses'],
        (value) => pulumi.decodeObjectList(
          value,
          KeyKeyAttributeKeyModesOfUse.fromMap,
        ),
      ),
      keyUsage: pulumi.decodeInput(map['keyUsage'], pulumi.decodeString),
    );
  }
}
