// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKeystore.
class const GetKeystoreResult({
  /// Aliases in this keystore.
  final List<String>? aliases,

  /// Resource ID for this keystore. Values must match the regular expression `[\w[:space:].-]{1,255}`.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aliases': ?aliases, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptional(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
