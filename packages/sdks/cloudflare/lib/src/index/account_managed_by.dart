// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountManagedBy({
  /// ID of the parent Organization, if one exists
  final pulumi.Input<String?>? parentOrgId,

  /// Name of the parent Organization, if one exists
  final pulumi.Input<String?>? parentOrgName,

  /// ID of the root Organization, if one exists
  final pulumi.Input<String?>? rootOrgId,

  /// Indicates whether the parent Organization hierarchy should be displayed
  final pulumi.Input<bool?>? shouldDisplayParentOrgs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentOrgId': ?parentOrgId,
      'parentOrgName': ?parentOrgName,
      'rootOrgId': ?rootOrgId,
      'shouldDisplayParentOrgs': ?shouldDisplayParentOrgs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentOrgId: pulumi.decodeOptionalInput(
        map['parentOrgId'],
        pulumi.decodeString,
      ),
      parentOrgName: pulumi.decodeOptionalInput(
        map['parentOrgName'],
        pulumi.decodeString,
      ),
      rootOrgId: pulumi.decodeOptionalInput(
        map['rootOrgId'],
        pulumi.decodeString,
      ),
      shouldDisplayParentOrgs: pulumi.decodeOptionalInput(
        map['shouldDisplayParentOrgs'],
        pulumi.decodeBool,
      ),
    );
  }
}
