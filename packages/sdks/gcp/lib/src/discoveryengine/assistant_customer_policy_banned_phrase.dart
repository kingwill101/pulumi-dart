// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssistantCustomerPolicyBannedPhrase({
  /// If true, diacritical marks (e.g., accents, umlauts) are ignored when
  /// matching banned phrases. For example, "cafe" would match "café".
  final pulumi.Input<bool?>? ignoreDiacritics,

  /// Match type for the banned phrase.
  /// The supported values: 'SIMPLE_STRING_MATCH', 'WORD_BOUNDARY_STRING_MATCH'.
  final pulumi.Input<String?>? matchType,

  /// The raw string content to be banned.
  required final pulumi.Input<String> phrase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreDiacritics': ?ignoreDiacritics,
      'matchType': ?matchType,
      'phrase': phrase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreDiacritics: pulumi.decodeOptionalInput(
        map['ignoreDiacritics'],
        pulumi.decodeBool,
      ),
      matchType: pulumi.decodeOptionalInput(
        map['matchType'],
        pulumi.decodeString,
      ),
      phrase: pulumi.decodeInput(map['phrase'], pulumi.decodeString),
    );
  }
}
