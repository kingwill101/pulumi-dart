// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RAI Custom Blocklist Item properties.
class const RaiBlocklistItemPropertiesResponse({
  /// If the pattern is a regex pattern.
  final pulumi.Input<bool?>? isRegex,

  /// Pattern to match against.
  final pulumi.Input<String?>? pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isRegex': ?isRegex, 'pattern': ?pattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isRegex: pulumi.decodeOptionalInput(map['isRegex'], pulumi.decodeBool),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
    );
  }
}
