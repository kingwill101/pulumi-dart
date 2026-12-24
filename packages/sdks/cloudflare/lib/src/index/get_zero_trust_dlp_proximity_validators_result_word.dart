// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpProximityValidatorsResultWord({
  /// How much a word contributes to a match's confidence when it is found nearby.
  required final pulumi.Input<String> weight,

  /// The word or phrase to look for. Must contain 1–128 characters and is matched
  /// case-insensitively.
  required final pulumi.Input<String> word,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'weight': weight, 'word': word};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeString),
      word: pulumi.decodeInput(map['word'], pulumi.decodeString),
    );
  }
}
