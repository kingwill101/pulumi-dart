// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWebAppHostKeysSlot.
class const ListWebAppHostKeysSlotResult({
  /// Host level function keys.
  final Map<String, String>? functionKeys,

  /// Secret key.
  final String? masterKey,

  /// System keys.
  final Map<String, String>? systemKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionKeys': ?functionKeys,
      'masterKey': ?masterKey,
      'systemKeys': ?systemKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionKeys: pulumi.decodeOptional(
        map['functionKeys'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      masterKey: pulumi.decodeOptional(map['masterKey'], pulumi.decodeString),
      systemKeys: pulumi.decodeOptional(
        map['systemKeys'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
