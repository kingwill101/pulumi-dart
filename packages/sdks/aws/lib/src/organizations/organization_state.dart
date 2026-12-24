// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_account.dart';
import 'organization_non_master_account.dart';
import 'organization_root.dart';

/// Input properties used for looking up and filtering Organization resources.
class const OrganizationState({
  /// List of organization accounts including the master account. For a list excluding the master account, see the `nonMasterAccounts` attribute. All elements have these attributes:
  final pulumi.Input<List<OrganizationAccount>?>? accounts,

  /// ARN of the root.
  final pulumi.Input<String?>? arn,

  /// List of AWS service principal names for which you want to enable integration with your organization. This is typically in the form of a URL, such as service-abbreviation.amazonaws.com. Organization must have `featureSet` set to `ALL`. Some services do not support enablement via this endpoint, see [warning in aws docs](https://docs.aws.amazon.com/organizations/latest/APIReference/API_EnableAWSServiceAccess.html).
  final pulumi.Input<List<String>?>? awsServiceAccessPrincipals,

  /// List of Organizations policy types to enable in the Organization Root. Organization must have `featureSet` set to `ALL`. For additional information about valid policy types (e.g., `AISERVICES_OPT_OUT_POLICY`, `BACKUP_POLICY`, `BEDROCK_POLICY`, `CHATBOT_POLICY`, `DECLARATIVE_POLICY_EC2`, `GUARDDUTY_POLICY`, `INSPECTOR_POLICY`, `RESOURCE_CONTROL_POLICY`, `S3_POLICY`, `SECURITYHUB_POLICY`, `SERVICE_CONTROL_POLICY`, `TAG_POLICY` and `UPGRADE_ROLLOUT_POLICY`), see the [AWS Organizations API Reference](https://docs.aws.amazon.com/organizations/latest/APIReference/API_EnablePolicyType.html). To enable `GUARDDUTY_POLICY`, `awsServiceAccessPrincipals` must include `guardduty.amazonaws.com`. To enable `INSPECTOR_POLICY`, `awsServiceAccessPrincipals` must include `inspector2.amazonaws.com`. To enable `SECURITYHUB_POLICY`, `awsServiceAccessPrincipals` must include `securityhub.amazonaws.com`.
  final pulumi.Input<List<String>?>? enabledPolicyTypes,

  /// Specify `ALL` (default) or `CONSOLIDATED_BILLING`.
  final pulumi.Input<String?>? featureSet,

  /// ARN of the master account.
  final pulumi.Input<String?>? masterAccountArn,

  /// Email address of the master account.
  final pulumi.Input<String?>? masterAccountEmail,

  /// Identifier of the master account.
  final pulumi.Input<String?>? masterAccountId,

  /// Name of the master account.
  final pulumi.Input<String?>? masterAccountName,

  /// List of organization accounts excluding the master account. For a list including the master account, see the `accounts` attribute. All elements have these attributes:
  final pulumi.Input<List<OrganizationNonMasterAccount>?>? nonMasterAccounts,

  /// Return (as attributes) only the results of the [`DescribeOrganization`](https://docs.aws.amazon.com/organizations/latest/APIReference/API_DescribeOrganization.html) API to avoid [API limits](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html#throttling-limits). When configured to `true` only the `arn`, `featureSet`, `masterAccountArn`, `masterAccountEmail` and `masterAccountId` attributes will be returned. All others will be empty. Default: `false`.
  final pulumi.Input<bool?>? returnOrganizationOnly,

  /// List of organization roots. All elements have these attributes:
  final pulumi.Input<List<OrganizationRoot>?>? roots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationAccount>,
            List<Map<String, dynamic>>
          >(
            accounts,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'awsServiceAccessPrincipals': ?awsServiceAccessPrincipals,
      'enabledPolicyTypes': ?enabledPolicyTypes,
      'featureSet': ?featureSet,
      'masterAccountArn': ?masterAccountArn,
      'masterAccountEmail': ?masterAccountEmail,
      'masterAccountId': ?masterAccountId,
      'masterAccountName': ?masterAccountName,
      'nonMasterAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationNonMasterAccount>,
            List<Map<String, dynamic>>
          >(
            nonMasterAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationNonMasterAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'returnOrganizationOnly': ?returnOrganizationOnly,
      'roots':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationRoot>,
            List<Map<String, dynamic>>
          >(
            roots,
            (value) =>
                pulumi.Input.encodeList<OrganizationRoot, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptionalInput(
        map['accounts'],
        (value) => pulumi.decodeObjectList(value, OrganizationAccount.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsServiceAccessPrincipals: pulumi.decodeOptionalInput(
        map['awsServiceAccessPrincipals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabledPolicyTypes: pulumi.decodeOptionalInput(
        map['enabledPolicyTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      featureSet: pulumi.decodeOptionalInput(
        map['featureSet'],
        pulumi.decodeString,
      ),
      masterAccountArn: pulumi.decodeOptionalInput(
        map['masterAccountArn'],
        pulumi.decodeString,
      ),
      masterAccountEmail: pulumi.decodeOptionalInput(
        map['masterAccountEmail'],
        pulumi.decodeString,
      ),
      masterAccountId: pulumi.decodeOptionalInput(
        map['masterAccountId'],
        pulumi.decodeString,
      ),
      masterAccountName: pulumi.decodeOptionalInput(
        map['masterAccountName'],
        pulumi.decodeString,
      ),
      nonMasterAccounts: pulumi.decodeOptionalInput(
        map['nonMasterAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationNonMasterAccount.fromMap,
        ),
      ),
      returnOrganizationOnly: pulumi.decodeOptionalInput(
        map['returnOrganizationOnly'],
        pulumi.decodeBool,
      ),
      roots: pulumi.decodeOptionalInput(
        map['roots'],
        (value) => pulumi.decodeObjectList(value, OrganizationRoot.fromMap),
      ),
    );
  }
}
