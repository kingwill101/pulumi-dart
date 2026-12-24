// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AWS organization data for the master account
class const AwsOrganizationalDataMasterResponse({
  /// If the multi cloud account is of membership type organization, list of accounts excluded from offering
  final pulumi.Input<List<String>?>? excludedAccountIds,

  /// The multi cloud account's membership type in the organization
  /// Expected value is 'Organization'.
  required final pulumi.Input<String> organizationMembershipType,

  /// If the multi cloud account is of membership type organization, this will be the name of the onboarding stackset
  final pulumi.Input<String?>? stacksetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedAccountIds': ?excludedAccountIds,
      'organizationMembershipType': organizationMembershipType,
      'stacksetName': ?stacksetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedAccountIds: pulumi.decodeOptionalInput(
        map['excludedAccountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationMembershipType: pulumi.decodeInput(
        map['organizationMembershipType'],
        pulumi.decodeString,
      ),
      stacksetName: pulumi.decodeOptionalInput(
        map['stacksetName'],
        pulumi.decodeString,
      ),
    );
  }
}
