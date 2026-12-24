// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_suspended_state.dart';

/// {@template pulumi_appautoscaling_target_target_args_doc}
/// The set of arguments for Target.
/// {@endtemplate}
/// {@macro pulumi_appautoscaling_target_target_args_doc}
class const TargetArgs({
  /// Max capacity of the scalable target.
  required final pulumi.Input<int> maxCapacity,

  /// Min capacity of the scalable target.
  required final pulumi.Input<int> minCapacity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource type and unique identifier string for the resource associated with the scaling policy. Documentation can be found in the `ResourceId` parameter at: [AWS Application Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_RegisterScalableTarget.html#API_RegisterScalableTarget_RequestParameters)
  required final pulumi.Input<String> resourceId,

  /// ARN of the IAM role that allows Application Auto Scaling to modify your scalable target on your behalf. This defaults to an IAM Service-Linked Role for most services and custom IAM Roles are ignored by the API for those namespaces. See the [AWS Application Auto Scaling documentation](https://docs.aws.amazon.com/autoscaling/application/userguide/security_iam_service-with-iam.html#security_iam_service-with-iam-roles) for more information about how this service interacts with IAM.
  final pulumi.Input<String?>? roleArn,

  /// Scalable dimension of the scalable target. Documentation can be found in the `ScalableDimension` parameter at: [AWS Application Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_RegisterScalableTarget.html#API_RegisterScalableTarget_RequestParameters)
  required final pulumi.Input<String> scalableDimension,

  /// AWS service namespace of the scalable target. Documentation can be found in the `ServiceNamespace` parameter at: [AWS Application Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_RegisterScalableTarget.html#API_RegisterScalableTarget_RequestParameters)
  required final pulumi.Input<String> serviceNamespace,

  /// Whether the scaling activities for a scalable target are in a suspended state.
  final pulumi.Input<TargetSuspendedState?>? suspendedState,

  /// Map of tags to assign to the scalable target. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': maxCapacity,
      'minCapacity': minCapacity,
      'region': ?region,
      'resourceId': resourceId,
      'roleArn': ?roleArn,
      'scalableDimension': scalableDimension,
      'serviceNamespace': serviceNamespace,
      'suspendedState':
          ?pulumi.Input.mapOptionalInputValue<
            TargetSuspendedState,
            Map<String, dynamic>
          >(suspendedState, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeInput(map['maxCapacity'], pulumi.decodeInt),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      scalableDimension: pulumi.decodeInput(
        map['scalableDimension'],
        pulumi.decodeString,
      ),
      serviceNamespace: pulumi.decodeInput(
        map['serviceNamespace'],
        pulumi.decodeString,
      ),
      suspendedState: pulumi.decodeOptionalObjectInput(
        map['suspendedState'],
        TargetSuspendedState.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
