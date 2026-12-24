// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AdministrativeUnitMember resources.
class const AdministrativeUnitMemberState({
  /// The object ID of the administrative unit you want to add the member to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? administrativeUnitObjectId,

  /// The object ID of the user or group you want to add as a member of the administrative unit. Changing this forces a new resource to be created.
  ///
  /// &gt; **Caution** When using the azuread.AdministrativeUnitMember resource to manage Administrative Unit membership for a group, you will need to use an `ignoreChanges = [administrativeUnitIds]` lifecycle meta argument for the `azuread.Group` resource, in order to avoid a persistent diff.
  final pulumi.Input<String?>? memberObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeUnitObjectId': ?administrativeUnitObjectId,
      'memberObjectId': ?memberObjectId,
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
    );
  }
}
