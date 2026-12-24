// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission_response.dart';
import 'principal_response.dart';

class const RbacPolicyResponse({
  /// Name of the RbacPolicy.
  required final pulumi.Input<String> name,

  /// The list of permissions.
  required final pulumi.Input<List<PermissionResponse>> permissions,

  /// The list of principals.
  required final pulumi.Input<List<PrincipalResponse>> principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'permissions':
          pulumi.Input.mapInputValue<
            List<PermissionResponse>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  PermissionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'principals':
          pulumi.Input.mapInputValue<
            List<PrincipalResponse>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<
                  PrincipalResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, PermissionResponse.fromMap),
      ),
      principals: pulumi.decodeInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(value, PrincipalResponse.fromMap),
      ),
    );
  }
}
