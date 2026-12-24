// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spaces_key_grant.dart';

/// {@template pulumi_index_spaces_key_spaces_key_args_doc}
/// The set of arguments for SpacesKey.
/// {@endtemplate}
/// {@macro pulumi_index_spaces_key_spaces_key_args_doc}
class const SpacesKeyArgs({
  /// A grant for the key (documented below).
  final pulumi.Input<List<SpacesKeyGrant>?>? grants,

  /// The name of the key
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grants':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpacesKeyGrant>,
            List<Map<String, dynamic>>
          >(
            grants,
            (value) =>
                pulumi.Input.encodeList<SpacesKeyGrant, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grants: pulumi.decodeOptionalInput(
        map['grants'],
        (value) => pulumi.decodeObjectList(value, SpacesKeyGrant.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
