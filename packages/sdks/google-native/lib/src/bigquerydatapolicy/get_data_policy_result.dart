// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_masking_policy_response.dart';

/// Result data returned by getDataPolicy.
class const GetDataPolicyResult({
  /// The data masking policy that specifies the data masking rule to use.
  final DataMaskingPolicyResponse? dataMaskingPolicy,

  /// User-assigned (human readable) ID of the data policy that needs to be unique within a project. Used as {data_policy_id} in part of the resource name.
  final String? dataPolicyId,

  /// Type of data policy.
  final String? dataPolicyType,

  /// Resource name of this data policy, in the format of `projects/{project_number}/locations/{location_id}/dataPolicies/{data_policy_id}`.
  final String? name,

  /// Policy tag resource name, in the format of `projects/{project_number}/locations/{location_id}/taxonomies/{taxonomy_id}/policyTags/{policyTag_id}`.
  final String? policyTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataMaskingPolicy': ?dataMaskingPolicy?.toMap(),
      'dataPolicyId': ?dataPolicyId,
      'dataPolicyType': ?dataPolicyType,
      'name': ?name,
      'policyTag': ?policyTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataMaskingPolicy: pulumi.decodeNullableObject(
        map['dataMaskingPolicy'],
        DataMaskingPolicyResponse.fromMap,
      ),
      dataPolicyId: pulumi.decodeOptional(
        map['dataPolicyId'],
        pulumi.decodeString,
      ),
      dataPolicyType: pulumi.decodeOptional(
        map['dataPolicyType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyTag: pulumi.decodeOptional(map['policyTag'], pulumi.decodeString),
    );
  }
}
