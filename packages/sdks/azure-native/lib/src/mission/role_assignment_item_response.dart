// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principal_response.dart';

/// Role assignment item that indicates which principals should be assigned this role definition
class const RoleAssignmentItemResponse({
  /// List of principal IDs to which to assign this role definition
  final pulumi.Input<List<PrincipalResponse>?>? principals,

  /// Role definition identifier
  required final pulumi.Input<String> roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principals':
          ?pulumi.Input.mapOptionalInputValue<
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
      'roleDefinitionId': roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(value, PrincipalResponse.fromMap),
      ),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
