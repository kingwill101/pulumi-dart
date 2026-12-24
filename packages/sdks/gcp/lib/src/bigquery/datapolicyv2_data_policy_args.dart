// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datapolicyv2_data_policy_data_governance_tag.dart';
import 'datapolicyv2_data_policy_data_masking_policy.dart';

/// {@template pulumi_bigquery_datapolicyv2_data_policy_datapolicyv2_data_policy_args_doc}
/// The set of arguments for Datapolicyv2DataPolicy.
/// {@endtemplate}
/// {@macro pulumi_bigquery_datapolicyv2_data_policy_datapolicyv2_data_policy_args_doc}
class const Datapolicyv2DataPolicyArgs({
  /// Data Governance tag bound to the Data Policy.
  /// Structure is documented below.
  final pulumi.Input<Datapolicyv2DataPolicyDataGovernanceTag?>?
  dataGovernanceTag,

  /// The policy used to specify data masking rule.
  /// Structure is documented below.
  final pulumi.Input<Datapolicyv2DataPolicyDataMaskingPolicy?>?
  dataMaskingPolicy,

  /// User-assigned (human readable) ID of the data policy that needs to be
  /// unique within a project. Used as {data_policy_id} in part of the resource
  /// name.
  required final pulumi.Input<String> dataPolicyId,

  /// Type of data policy.
  /// Possible values:
  /// DATA_MASKING_POLICY
  /// RAW_DATA_ACCESS_POLICY
  /// COLUMN_LEVEL_SECURITY_POLICY
  required final pulumi.Input<String> dataPolicyType,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The etag for this Data Policy.
  /// This field is used for UpdateDataPolicy calls. If Data Policy exists, this
  /// field is required and must match the server's etag. It will also be
  /// populated in the response of GetDataPolicy, CreateDataPolicy, and
  /// UpdateDataPolicy calls.
  final pulumi.Input<String?>? etag,

  /// The list of IAM principals that have Fine Grained Access to the underlying
  /// data goverened by this data policy.
  /// Uses the [IAM V2 principal
  /// syntax](https://cloud.google.com/iam/docs/principal-identifiers#v2) Only
  /// supports principal types users, groups, serviceaccounts, cloudidentity.
  /// This field is supported in V2 Data Policy only. In case of V1 data policies
  /// (i.e. verion = 1 and policyTag is set), this field is not populated.
  final pulumi.Input<List<String>?>? grantees,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataGovernanceTag':
          ?pulumi.Input.mapOptionalInputValue<
            Datapolicyv2DataPolicyDataGovernanceTag,
            Map<String, dynamic>
          >(dataGovernanceTag, (value) => value.toMap()),
      'dataMaskingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            Datapolicyv2DataPolicyDataMaskingPolicy,
            Map<String, dynamic>
          >(dataMaskingPolicy, (value) => value.toMap()),
      'dataPolicyId': dataPolicyId,
      'dataPolicyType': dataPolicyType,
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'grantees': ?grantees,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataGovernanceTag: pulumi.decodeOptionalObjectInput(
        map['dataGovernanceTag'],
        Datapolicyv2DataPolicyDataGovernanceTag.fromMap,
      ),
      dataMaskingPolicy: pulumi.decodeOptionalObjectInput(
        map['dataMaskingPolicy'],
        Datapolicyv2DataPolicyDataMaskingPolicy.fromMap,
      ),
      dataPolicyId: pulumi.decodeInput(
        map['dataPolicyId'],
        pulumi.decodeString,
      ),
      dataPolicyType: pulumi.decodeInput(
        map['dataPolicyType'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      grantees: pulumi.decodeOptionalInput(
        map['grantees'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
