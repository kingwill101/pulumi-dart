// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organization_account.dart';
import 'get_organization_non_master_account.dart';
import 'get_organization_root.dart';

/// Result data returned by getOrganization.
class const GetOrganizationResult({
  /// List of organization accounts including the master account. For a list excluding the master account, see the `nonMasterAccounts` attribute. All elements have these attributes:
  final List<GetOrganizationAccount>? accounts,

  /// ARN of the root.
  final String? arn,

  /// List of AWS service principal names that have integration enabled with your organization. Organization must have `featureSet` set to `ALL`. For additional information, see the [AWS Organizations User Guide](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html).
  final List<String>? awsServiceAccessPrincipals,

  /// List of Organizations policy types that are enabled in the Organization Root. Organization must have `featureSet` set to `ALL`. For additional information about valid policy types (e.g., `SERVICE_CONTROL_POLICY`), see the [AWS Organizations API Reference](https://docs.aws.amazon.com/organizations/latest/APIReference/API_EnablePolicyType.html).
  final List<String>? enabledPolicyTypes,

  /// FeatureSet of the organization.
  final String? featureSet,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the account that is designated as the master account for the organization.
  final String? masterAccountArn,

  /// Email address that is associated with the AWS account that is designated as the master account for the organization.
  final String? masterAccountEmail,

  /// Unique identifier (ID) of the master account of an organization.
  final String? masterAccountId,

  /// Name of the master account of an organization.
  final String? masterAccountName,

  /// List of organization accounts excluding the master account. For a list including the master account, see the `accounts` attribute. All elements have these attributes:
  final List<GetOrganizationNonMasterAccount>? nonMasterAccounts,
  final bool? returnOrganizationOnly,

  /// List of organization roots. All elements have these attributes:
  final List<GetOrganizationRoot>? roots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?switch (accounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetOrganizationAccount, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'arn': ?arn,
      'awsServiceAccessPrincipals': ?awsServiceAccessPrincipals,
      'enabledPolicyTypes': ?enabledPolicyTypes,
      'featureSet': ?featureSet,
      'id': ?id,
      'masterAccountArn': ?masterAccountArn,
      'masterAccountEmail': ?masterAccountEmail,
      'masterAccountId': ?masterAccountId,
      'masterAccountName': ?masterAccountName,
      'nonMasterAccounts': ?switch (nonMasterAccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrganizationNonMasterAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'returnOrganizationOnly': ?returnOrganizationOnly,
      'roots': ?switch (roots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetOrganizationRoot, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptional(
        map['accounts'],
        (value) =>
            pulumi.decodeObjectList(value, GetOrganizationAccount.fromMap),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsServiceAccessPrincipals: pulumi.decodeOptional(
        map['awsServiceAccessPrincipals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabledPolicyTypes: pulumi.decodeOptional(
        map['enabledPolicyTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      featureSet: pulumi.decodeOptional(map['featureSet'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      masterAccountArn: pulumi.decodeOptional(
        map['masterAccountArn'],
        pulumi.decodeString,
      ),
      masterAccountEmail: pulumi.decodeOptional(
        map['masterAccountEmail'],
        pulumi.decodeString,
      ),
      masterAccountId: pulumi.decodeOptional(
        map['masterAccountId'],
        pulumi.decodeString,
      ),
      masterAccountName: pulumi.decodeOptional(
        map['masterAccountName'],
        pulumi.decodeString,
      ),
      nonMasterAccounts: pulumi.decodeOptional(
        map['nonMasterAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationNonMasterAccount.fromMap,
        ),
      ),
      returnOrganizationOnly: pulumi.decodeOptional(
        map['returnOrganizationOnly'],
        pulumi.decodeBool,
      ),
      roots: pulumi.decodeOptional(
        map['roots'],
        (value) => pulumi.decodeObjectList(value, GetOrganizationRoot.fromMap),
      ),
    );
  }
}
