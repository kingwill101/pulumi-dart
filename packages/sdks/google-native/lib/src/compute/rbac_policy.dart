// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission.dart';
import 'principal.dart';

class const RbacPolicy({
  /// Name of the RbacPolicy.
  final pulumi.Input<String?>? name,

  /// The list of permissions.
  final pulumi.Input<List<Permission>?>? permissions,

  /// The list of principals.
  final pulumi.Input<List<Principal>?>? principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Permission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<Permission, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'principals':
          ?pulumi.Input.mapOptionalInputValue<
            List<Principal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) => pulumi.Input.encodeList<Principal, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, Permission.fromMap),
      ),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(value, Principal.fromMap),
      ),
    );
  }
}
