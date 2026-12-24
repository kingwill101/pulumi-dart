// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Discovery Scope. This had added validations
class const StorageDiscoveryScopeResponse({
  /// Display name of the collection
  required final pulumi.Input<String> displayName,

  /// Resource types for the collection
  required final pulumi.Input<List<String>> resourceTypes,

  /// The storage account tags keys to filter
  final pulumi.Input<List<String>?>? tagKeysOnly,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'resourceTypes': resourceTypes,
      'tagKeysOnly': ?tagKeysOnly,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      resourceTypes: pulumi.decodeInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagKeysOnly: pulumi.decodeOptionalInput(
        map['tagKeysOnly'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
