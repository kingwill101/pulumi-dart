// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_detail.dart';
import 'lifecycle_policy_resource_selection.dart';

/// {@template pulumi_imagebuilder_lifecycle_policy_lifecycle_policy_args_doc}
/// The set of arguments for LifecyclePolicy.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_lifecycle_policy_lifecycle_policy_args_doc}
class const LifecyclePolicyArgs({
  /// description for the lifecycle policy.
  final pulumi.Input<String?>? description,

  /// ARN for the IAM role you create that grants Image Builder access to run lifecycle actions. More information about this role can be found [`here`](https://docs.aws.amazon.com/imagebuilder/latest/userguide/image-lifecycle-prerequisites.html#image-lifecycle-prereq-role).
  required final pulumi.Input<String> executionRole,

  /// The name of the lifecycle policy to create.
  final pulumi.Input<String?>? name,

  /// Configuration block with policy details. Detailed below.
  required final pulumi.Input<List<LifecyclePolicyPolicyDetail>> policyDetails,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Selection criteria for the resources that the lifecycle policy applies to. Detailed below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<LifecyclePolicyResourceSelection>
  resourceSelection,

  /// The type of Image Builder resource that the lifecycle policy applies to. Valid values: `AMI_IMAGE` or `CONTAINER_IMAGE`.
  required final pulumi.Input<String> resourceType,

  /// The status of the lifecycle policy.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags for the Image Builder Lifecycle Policy. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'executionRole': executionRole,
      'name': ?name,
      'policyDetails':
          pulumi.Input.mapInputValue<
            List<LifecyclePolicyPolicyDetail>,
            List<Map<String, dynamic>>
          >(
            policyDetails,
            (value) =>
                pulumi.Input.encodeList<
                  LifecyclePolicyPolicyDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'resourceSelection':
          pulumi.Input.mapInputValue<
            LifecyclePolicyResourceSelection,
            Map<String, dynamic>
          >(resourceSelection, (value) => value.toMap()),
      'resourceType': resourceType,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executionRole: pulumi.decodeInput(
        map['executionRole'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyDetails: pulumi.decodeInput(
        map['policyDetails'],
        (value) =>
            pulumi.decodeObjectList(value, LifecyclePolicyPolicyDetail.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceSelection: pulumi.decodeObjectInput(
        map['resourceSelection'],
        LifecyclePolicyResourceSelection.fromMap,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
