// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restrictions.dart';

/// {@template pulumi_apikeys_v2_key_args_doc}
/// The set of arguments for Key.
/// {@endtemplate}
/// {@macro pulumi_apikeys_v2_key_args_doc}
class const KeyArgs({
  /// Annotations is an unstructured key-value map stored with a policy that may be set by external tools to store and retrieve arbitrary metadata. They are not queryable and should be preserved when modifying objects.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Human-readable display name of this key that you can modify. The maximum length is 63 characters.
  final pulumi.Input<String?>? displayName,

  /// User specified key id (optional). If specified, it will become the final component of the key resource name. The id must be unique within the project, must conform with RFC-1034, is restricted to lower-cased letters, and has a maximum length of 63 characters. In another word, the id must match the regular expression: `[a-z]([a-z0-9-]{0,61}[a-z0-9])?`. The id must NOT be a UUID-like string.
  final pulumi.Input<String?>? keyId,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Key restrictions.
  final pulumi.Input<Restrictions?>? restrictions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'displayName': ?displayName,
      'keyId': ?keyId,
      'location': ?location,
      'project': ?project,
      'restrictions':
          ?pulumi.Input.mapOptionalInputValue<
            Restrictions,
            Map<String, dynamic>
          >(restrictions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      restrictions: pulumi.decodeOptionalObjectInput(
        map['restrictions'],
        Restrictions.fromMap,
      ),
    );
  }
}
