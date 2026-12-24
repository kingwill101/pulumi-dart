// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_administrative_unit_administrative_unit_args_doc}
/// The set of arguments for AdministrativeUnit.
/// {@endtemplate}
/// {@macro pulumi_index_administrative_unit_administrative_unit_args_doc}
class const AdministrativeUnitArgs({
  /// The description of the administrative unit.
  final pulumi.Input<String?>? description,

  /// The display name of the administrative unit.
  required final pulumi.Input<String> displayName,

  /// Whether the administrative unit and its members are hidden or publicly viewable in the directory.
  final pulumi.Input<bool?>? hiddenMembershipEnabled,

  /// A set of object IDs of members who should be present in this administrative unit. Supported object types are Users or Groups.
  ///
  /// &gt; **Caution** When using the `members` property of the azuread.AdministrativeUnit resource, to manage Administrative Unit membership for a group, you will need to use an `ignoreChanges = [administrativeUnitIds]` lifecycle meta argument for the `azuread.Group` resource, in order to avoid a persistent diff.
  ///
  /// &gt; **Warning** Do not use the `members` property at the same time as the azuread.AdministrativeUnitMember resource for the same administrative unit. Doing so will cause a conflict and administrative unit members will be removed.
  final pulumi.Input<List<String>?>? members,

  /// If `true`, will return an error if an existing administrative unit is found with the same name
  final pulumi.Input<bool?>? preventDuplicateNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'hiddenMembershipEnabled': ?hiddenMembershipEnabled,
      'members': ?members,
      'preventDuplicateNames': ?preventDuplicateNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      hiddenMembershipEnabled: pulumi.decodeOptionalInput(
        map['hiddenMembershipEnabled'],
        pulumi.decodeBool,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preventDuplicateNames: pulumi.decodeOptionalInput(
        map['preventDuplicateNames'],
        pulumi.decodeBool,
      ),
    );
  }
}
