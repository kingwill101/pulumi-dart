// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AdministrativeUnitRoleMember resources.
class const AdministrativeUnitRoleMemberState({
  /// The object ID of the administrative unit you want to add the member to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? administrativeUnitObjectId,

  /// The object ID of the user, group or service principal you want to add as a member of the administrative unit. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? memberObjectId,

  /// The object ID of the directory role you want to assign. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? roleObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeUnitObjectId': ?administrativeUnitObjectId,
      'memberObjectId': ?memberObjectId,
      'roleObjectId': ?roleObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeUnitObjectId: pulumi.decodeOptionalInput(
        map['administrativeUnitObjectId'],
        pulumi.decodeString,
      ),
      memberObjectId: pulumi.decodeOptionalInput(
        map['memberObjectId'],
        pulumi.decodeString,
      ),
      roleObjectId: pulumi.decodeOptionalInput(
        map['roleObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
