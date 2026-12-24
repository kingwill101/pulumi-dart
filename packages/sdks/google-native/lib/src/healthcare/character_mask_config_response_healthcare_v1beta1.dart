// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mask a string by replacing its characters with a fixed character.
class const CharacterMaskConfigResponseHealthcareV1beta1({
  /// Character to mask the sensitive values. If not supplied, defaults to "*".
  required final pulumi.Input<String> maskingCharacter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maskingCharacter': maskingCharacter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maskingCharacter: pulumi.decodeInput(
        map['maskingCharacter'],
        pulumi.decodeString,
      ),
    );
  }
}
