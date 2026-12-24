// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Property/Properties which represent a unique ID.
class const StrongIdResponse({
  /// Localized descriptions.
  final pulumi.Input<Map<String, String>?>? description,

  /// Localized display name.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The properties which make up the unique ID.
  required final pulumi.Input<List<String>> keyPropertyNames,

  /// The Name identifying the strong ID.
  required final pulumi.Input<String> strongIdName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'keyPropertyNames': keyPropertyNames,
      'strongIdName': strongIdName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      keyPropertyNames: pulumi.decodeInput(
        map['keyPropertyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      strongIdName: pulumi.decodeInput(
        map['strongIdName'],
        pulumi.decodeString,
      ),
    );
  }
}
