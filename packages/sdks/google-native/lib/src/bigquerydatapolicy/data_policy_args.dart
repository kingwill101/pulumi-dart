// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_masking_policy.dart';
import 'data_policy_data_policy_type.dart';

/// {@template pulumi_bigquerydatapolicy_v1_data_policy_args_doc}
/// The set of arguments for DataPolicy.
/// {@endtemplate}
/// {@macro pulumi_bigquerydatapolicy_v1_data_policy_args_doc}
class const DataPolicyArgs({
  /// The data masking policy that specifies the data masking rule to use.
  final pulumi.Input<DataMaskingPolicy?>? dataMaskingPolicy,

  /// User-assigned (human readable) ID of the data policy that needs to be unique within a project. Used as {data_policy_id} in part of the resource name.
  final pulumi.Input<String?>? dataPolicyId,

  /// Type of data policy.
  final pulumi.Input<DataPolicyDataPolicyType?>? dataPolicyType,
  final pulumi.Input<String?>? location,

  /// Policy tag resource name, in the format of `projects/{project_number}/locations/{location_id}/taxonomies/{taxonomy_id}/policyTags/{policyTag_id}`.
  final pulumi.Input<String?>? policyTag,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataMaskingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DataMaskingPolicy,
            Map<String, dynamic>
          >(dataMaskingPolicy, (value) => value.toMap()),
      'dataPolicyId': ?dataPolicyId,
      'dataPolicyType':
          ?pulumi.Input.mapOptionalInputValue<DataPolicyDataPolicyType, String>(
            dataPolicyType,
            (value) => value.wireValue,
          ),
      'location': ?location,
      'policyTag': ?policyTag,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataMaskingPolicy: pulumi.decodeOptionalObjectInput(
        map['dataMaskingPolicy'],
        DataMaskingPolicy.fromMap,
      ),
      dataPolicyId: pulumi.decodeOptionalInput(
        map['dataPolicyId'],
        pulumi.decodeString,
      ),
      dataPolicyType: pulumi.decodeEnumOptionalInput(
        map['dataPolicyType'],
        DataPolicyDataPolicyType.fromValue,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      policyTag: pulumi.decodeOptionalInput(
        map['policyTag'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
