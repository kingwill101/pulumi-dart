// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AWS organization data for the member account
class const AwsOrganizationalDataMemberResponse({
  /// The multi cloud account's membership type in the organization
  /// Expected value is 'Member'.
  required final pulumi.Input<String> organizationMembershipType,

  /// If the multi cloud account is not of membership type organization, this will be the ID of the account's parent
  final pulumi.Input<String?>? parentHierarchyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationMembershipType': organizationMembershipType,
      'parentHierarchyId': ?parentHierarchyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationMembershipType: pulumi.decodeInput(
        map['organizationMembershipType'],
        pulumi.decodeString,
      ),
      parentHierarchyId: pulumi.decodeOptionalInput(
        map['parentHierarchyId'],
        pulumi.decodeString,
      ),
    );
  }
}
