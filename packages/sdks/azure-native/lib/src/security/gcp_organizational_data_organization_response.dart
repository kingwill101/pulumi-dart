// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The gcpOrganization data for the parent account
class const GcpOrganizationalDataOrganizationResponse({
  /// If the multi cloud account is of membership type organization, list of accounts excluded from offering
  final pulumi.Input<List<String>?>? excludedProjectNumbers,

  /// The multi cloud account's membership type in the organization
  /// Expected value is 'Organization'.
  required final pulumi.Input<String> organizationMembershipType,

  /// GCP organization name
  required final pulumi.Input<String> organizationName,

  /// The service account email address which represents the organization level permissions container.
  final pulumi.Input<String?>? serviceAccountEmailAddress,

  /// The GCP workload identity provider id which represents the permissions required to auto provision security connectors
  final pulumi.Input<String?>? workloadIdentityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedProjectNumbers': ?excludedProjectNumbers,
      'organizationMembershipType': organizationMembershipType,
      'organizationName': organizationName,
      'serviceAccountEmailAddress': ?serviceAccountEmailAddress,
      'workloadIdentityProviderId': ?workloadIdentityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedProjectNumbers: pulumi.decodeOptionalInput(
        map['excludedProjectNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationMembershipType: pulumi.decodeInput(
        map['organizationMembershipType'],
        pulumi.decodeString,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      serviceAccountEmailAddress: pulumi.decodeOptionalInput(
        map['serviceAccountEmailAddress'],
        pulumi.decodeString,
      ),
      workloadIdentityProviderId: pulumi.decodeOptionalInput(
        map['workloadIdentityProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
