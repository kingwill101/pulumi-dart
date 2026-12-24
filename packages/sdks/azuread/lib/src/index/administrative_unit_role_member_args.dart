// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_administrative_unit_role_member_administrative_unit_role_member_args_doc}
/// The set of arguments for AdministrativeUnitRoleMember.
/// {@endtemplate}
/// {@macro pulumi_index_administrative_unit_role_member_administrative_unit_role_member_args_doc}
class const AdministrativeUnitRoleMemberArgs({
  /// The object ID of the administrative unit you want to add the member to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> administrativeUnitObjectId,

  /// The object ID of the user, group or service principal you want to add as a member of the administrative unit. Changing this forces a new resource to be created.
  required final pulumi.Input<String> memberObjectId,

  /// The object ID of the directory role you want to assign. Changing this forces a new resource to be created.
  required final pulumi.Input<String> roleObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeUnitObjectId': administrativeUnitObjectId,
      'memberObjectId': memberObjectId,
      'roleObjectId': roleObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeUnitObjectId: pulumi.decodeInput(
        map['administrativeUnitObjectId'],
        pulumi.decodeString,
      ),
      memberObjectId: pulumi.decodeInput(
        map['memberObjectId'],
        pulumi.decodeString,
      ),
      roleObjectId: pulumi.decodeInput(
        map['roleObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
