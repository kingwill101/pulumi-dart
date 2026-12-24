// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The gcpOrganization data for the member account
class const GcpOrganizationalDataMemberResponse({
  /// The GCP management project number from organizational onboarding
  final pulumi.Input<String?>? managementProjectNumber,

  /// The multi cloud account's membership type in the organization
  /// Expected value is 'Member'.
  required final pulumi.Input<String> organizationMembershipType,

  /// If the multi cloud account is not of membership type organization, this will be the ID of the project's parent
  final pulumi.Input<String?>? parentHierarchyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementProjectNumber': ?managementProjectNumber,
      'organizationMembershipType': organizationMembershipType,
      'parentHierarchyId': ?parentHierarchyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementProjectNumber: pulumi.decodeOptionalInput(
        map['managementProjectNumber'],
        pulumi.decodeString,
      ),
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
