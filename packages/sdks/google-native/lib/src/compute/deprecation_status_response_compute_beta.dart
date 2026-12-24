// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rollout_policy_response_compute_beta.dart';

/// Deprecation status for a public resource.
class const DeprecationStatusResponseComputeBeta({
  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to DELETED. This is only informational and the status will not change unless the client explicitly changes it.
  required final pulumi.Input<String> deleted,

  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to DEPRECATED. This is only informational and the status will not change unless the client explicitly changes it.
  required final pulumi.Input<String> deprecated,

  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to OBSOLETE. This is only informational and the status will not change unless the client explicitly changes it.
  required final pulumi.Input<String> obsolete,

  /// The URL of the suggested replacement for a deprecated resource. The suggested replacement resource must be the same kind of resource as the deprecated resource.
  required final pulumi.Input<String> replacement,

  /// The deprecation state of this resource. This can be ACTIVE, DEPRECATED, OBSOLETE, or DELETED. Operations which communicate the end of life date for an image, can use ACTIVE. Operations which create a new resource using a DEPRECATED resource will return successfully, but with a warning indicating the deprecated resource and recommending its replacement. Operations which use OBSOLETE or DELETED resources will be rejected and result in an error.
  required final pulumi.Input<String> state,

  /// The rollout policy for this deprecation. This policy is only enforced by image family views. The rollout policy restricts the zones where the associated resource is considered in a deprecated state. When the rollout policy does not include the user specified zone, or if the zone is rolled out, the associated resource is considered in a deprecated state. The rollout policy for this deprecation is read-only, except for allowlisted users. This field might not be configured. To view the latest non-deprecated image in a specific zone, use the imageFamilyViews.get method.
  required final pulumi.Input<RolloutPolicyResponseComputeBeta> stateOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleted': deleted,
      'deprecated': deprecated,
      'obsolete': obsolete,
      'replacement': replacement,
      'state': state,
      'stateOverride':
          pulumi.Input.mapInputValue<
            RolloutPolicyResponseComputeBeta,
            Map<String, dynamic>
          >(stateOverride, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleted: pulumi.decodeInput(map['deleted'], pulumi.decodeString),
      deprecated: pulumi.decodeInput(map['deprecated'], pulumi.decodeString),
      obsolete: pulumi.decodeInput(map['obsolete'], pulumi.decodeString),
      replacement: pulumi.decodeInput(map['replacement'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateOverride: pulumi.decodeObjectInput(
        map['stateOverride'],
        RolloutPolicyResponseComputeBeta.fromMap,
      ),
    );
  }
}
