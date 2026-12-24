// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountsResultManagedBy({
  /// ID of the parent Organization, if one exists
  required final pulumi.Input<String> parentOrgId,

  /// Name of the parent Organization, if one exists
  required final pulumi.Input<String> parentOrgName,

  /// ID of the root Organization, if one exists
  required final pulumi.Input<String> rootOrgId,

  /// Indicates whether the parent Organization hierarchy should be displayed
  required final pulumi.Input<bool> shouldDisplayParentOrgs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentOrgId': parentOrgId,
      'parentOrgName': parentOrgName,
      'rootOrgId': rootOrgId,
      'shouldDisplayParentOrgs': shouldDisplayParentOrgs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentOrgId: pulumi.decodeInput(map['parentOrgId'], pulumi.decodeString),
      parentOrgName: pulumi.decodeInput(
        map['parentOrgName'],
        pulumi.decodeString,
      ),
      rootOrgId: pulumi.decodeInput(map['rootOrgId'], pulumi.decodeString),
      shouldDisplayParentOrgs: pulumi.decodeInput(
        map['shouldDisplayParentOrgs'],
        pulumi.decodeBool,
      ),
    );
  }
}
