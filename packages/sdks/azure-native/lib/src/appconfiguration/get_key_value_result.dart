// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKeyValue.
class const GetKeyValueResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The content type of the key-value's value.
  /// Providing a proper content-type can enable transformations of values when they are retrieved by applications.
  final String? contentType,

  /// An ETag indicating the state of a key-value within a configuration store.
  final String? eTag,

  /// The resource ID.
  final String? id,

  /// The primary identifier of a key-value.
  /// The key is used in unison with the label to uniquely identify a key-value.
  final String? key,

  /// A value used to group key-values.
  /// The label is used in unison with the key to uniquely identify a key-value.
  final String? label,

  /// The last time a modifying operation was performed on the given key-value.
  final String? lastModified,

  /// A value indicating whether the key-value is locked.
  /// A locked key-value may not be modified until it is unlocked.
  final bool? locked,

  /// The name of the resource.
  final String? name,

  /// A dictionary of tags that can help identify what a key-value may be applicable for.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,

  /// The value of the key-value.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'contentType': ?contentType,
      'eTag': ?eTag,
      'id': ?id,
      'key': ?key,
      'label': ?label,
      'lastModified': ?lastModified,
      'locked': ?locked,
      'name': ?name,
      'tags': ?tags,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeOptional(map['locked'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
