// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalakeanalytics_get_compute_policy_args_doc}
/// Arguments for getComputePolicy.
/// {@endtemplate}
/// {@macro pulumi_datalakeanalytics_get_compute_policy_args_doc}
class const GetComputePolicyArgs({
  /// The name of the Data Lake Analytics account.
  required final pulumi.Input<String> accountName,

  /// The name of the compute policy to retrieve.
  required final pulumi.Input<String> computePolicyName,

  /// The name of the Azure resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'computePolicyName': computePolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      computePolicyName: pulumi.decodeInput(
        map['computePolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
