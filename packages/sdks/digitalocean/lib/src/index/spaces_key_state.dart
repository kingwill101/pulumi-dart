// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spaces_key_grant.dart';

/// Input properties used for looking up and filtering SpacesKey resources.
class const SpacesKeyState({
  /// The access key ID of the key
  final pulumi.Input<String?>? accessKey,

  /// The creation time of the key
  final pulumi.Input<String?>? createdAt,

  /// A grant for the key (documented below).
  final pulumi.Input<List<SpacesKeyGrant>?>? grants,

  /// The name of the key
  final pulumi.Input<String?>? name,

  /// The access key secret of the key
  final pulumi.Input<String?>? secretKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'createdAt': ?createdAt,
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
      'secretKey': ?secretKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      grants: pulumi.decodeOptionalInput(
        map['grants'],
        (value) => pulumi.decodeObjectList(value, SpacesKeyGrant.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretKey: pulumi.decodeOptionalInput(
        map['secretKey'],
        pulumi.decodeString,
      ),
    );
  }
}
