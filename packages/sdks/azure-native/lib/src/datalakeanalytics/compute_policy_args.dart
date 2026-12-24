// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalakeanalytics_compute_policy_args_doc}
/// The set of arguments for ComputePolicy.
/// {@endtemplate}
/// {@macro pulumi_datalakeanalytics_compute_policy_args_doc}
class const ComputePolicyArgs({
  /// The name of the Data Lake Analytics account.
  required final pulumi.Input<String> accountName,

  /// The name of the compute policy to create or update.
  final pulumi.Input<String?>? computePolicyName,

  /// The maximum degree of parallelism per job this user can use to submit jobs. This property, the min priority per job property, or both must be passed.
  final pulumi.Input<int?>? maxDegreeOfParallelismPerJob,

  /// The minimum priority per job this user can use to submit jobs. This property, the max degree of parallelism per job property, or both must be passed.
  final pulumi.Input<int?>? minPriorityPerJob,

  /// The AAD object identifier for the entity to create a policy for.
  required final pulumi.Input<String> objectId,

  /// The type of AAD object the object identifier refers to.
  required final pulumi.Input<dynamic> objectType,

  /// The name of the Azure resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'computePolicyName': ?computePolicyName,
      'maxDegreeOfParallelismPerJob': ?maxDegreeOfParallelismPerJob,
      'minPriorityPerJob': ?minPriorityPerJob,
      'objectId': objectId,
      'objectType': objectType,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      computePolicyName: pulumi.decodeOptionalInput(
        map['computePolicyName'],
        pulumi.decodeString,
      ),
      maxDegreeOfParallelismPerJob: pulumi.decodeOptionalInput(
        map['maxDegreeOfParallelismPerJob'],
        pulumi.decodeInt,
      ),
      minPriorityPerJob: pulumi.decodeOptionalInput(
        map['minPriorityPerJob'],
        pulumi.decodeInt,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
