// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devtestlab_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_policy_args_doc}
class const PolicyArgs({
  /// The description of the policy.
  final pulumi.Input<String?>? description,

  /// The evaluator type of the policy (i.e. AllowedValuesPolicy, MaxValuePolicy).
  final pulumi.Input<dynamic>? evaluatorType,

  /// The fact data of the policy.
  final pulumi.Input<String?>? factData,

  /// The fact name of the policy (e.g. LabVmCount, LabVmSize, MaxVmsAllowedPerLab, etc.
  final pulumi.Input<dynamic>? factName,

  /// labs
  required final pulumi.Input<String> labName,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// The name of the Policy
  final pulumi.Input<String?>? name,

  /// policysets
  required final pulumi.Input<String> policySetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The status of the policy.
  final pulumi.Input<dynamic>? status,

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The threshold of the policy (i.e. a number for MaxValuePolicy, and a JSON array of values for AllowedValuesPolicy).
  final pulumi.Input<String?>? threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'evaluatorType': ?evaluatorType,
      'factData': ?factData,
      'factName': ?factName,
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'policySetName': policySetName,
      'resourceGroupName': resourceGroupName,
      'status': ?status,
      'tags': ?tags,
      'threshold': ?threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      evaluatorType: pulumi.decodeOptionalInput(
        map['evaluatorType'],
        (value) => value,
      ),
      factData: pulumi.decodeOptionalInput(
        map['factData'],
        pulumi.decodeString,
      ),
      factName: pulumi.decodeOptionalInput(map['factName'], (value) => value),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policySetName: pulumi.decodeInput(
        map['policySetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threshold: pulumi.decodeOptionalInput(
        map['threshold'],
        pulumi.decodeString,
      ),
    );
  }
}
