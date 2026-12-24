// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rollout_kind_error_budget.dart';

/// {@template pulumi_saasruntime_rollout_kind_rollout_kind_args_doc}
/// The set of arguments for RolloutKind.
/// {@endtemplate}
/// {@macro pulumi_saasruntime_rollout_kind_rollout_kind_args_doc}
class const RolloutKindArgs({
  /// Annotations is an unstructured key-value map stored with a resource that
  /// may be set by external tools to store and retrieve arbitrary metadata.
  /// They are not queryable and should be preserved when modifying objects.
  /// More info: https://kubernetes.io/docs/user-guide/annotations
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The configuration for error budget. If the number of failed units exceeds
  /// max(allowed_count, allowedRatio * total_units), the rollout will be paused.
  /// Structure is documented below.
  final pulumi.Input<RolloutKindErrorBudget?>? errorBudget,

  /// The labels on the resource, which can be used for categorization.
  /// similar to Kubernetes resource labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID value for the new rollout kind.
  required final pulumi.Input<String> rolloutKindId,

  /// The strategy used for executing a Rollout. This is a required field.
  /// There are two supported values strategies which are used to control a rollout.
  /// - "Google.Cloud.Simple.AllAtOnce"
  /// - "Google.Cloud.Simple.OneLocationAtATime"
  /// A rollout with one of these simple strategies will rollout across
  /// all locations defined in the associated UnitKind's Saas Locations.
  final pulumi.Input<String?>? rolloutOrchestrationStrategy,

  /// CEL(https://github.com/google/cel-spec) formatted filter string against
  /// Unit. The filter will be applied to determine the eligible unit population.
  /// This filter can only reduce, but not expand the scope of the rollout.
  final pulumi.Input<String?>? unitFilter,

  /// UnitKind that this rollout kind corresponds to. Rollouts stemming from this
  /// rollout kind will target the units of this unit kind. In other words, this
  /// defines the population of target units to be upgraded by rollouts.
  required final pulumi.Input<String> unitKind,

  /// The config for updating the unit kind. By default, the unit kind will be
  /// updated on the rollout start.
  /// Possible values:
  /// UPDATE_UNIT_KIND_STRATEGY_ON_START
  /// UPDATE_UNIT_KIND_STRATEGY_NEVER
  /// Possible values are: `UPDATE_UNIT_KIND_STRATEGY_ON_START`, `UPDATE_UNIT_KIND_STRATEGY_NEVER`.
  final pulumi.Input<String?>? updateUnitKindStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'deletionPolicy': ?deletionPolicy,
      'errorBudget':
          ?pulumi.Input.mapOptionalInputValue<
            RolloutKindErrorBudget,
            Map<String, dynamic>
          >(errorBudget, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'rolloutKindId': rolloutKindId,
      'rolloutOrchestrationStrategy': ?rolloutOrchestrationStrategy,
      'unitFilter': ?unitFilter,
      'unitKind': unitKind,
      'updateUnitKindStrategy': ?updateUnitKindStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      errorBudget: pulumi.decodeOptionalObjectInput(
        map['errorBudget'],
        RolloutKindErrorBudget.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rolloutKindId: pulumi.decodeInput(
        map['rolloutKindId'],
        pulumi.decodeString,
      ),
      rolloutOrchestrationStrategy: pulumi.decodeOptionalInput(
        map['rolloutOrchestrationStrategy'],
        pulumi.decodeString,
      ),
      unitFilter: pulumi.decodeOptionalInput(
        map['unitFilter'],
        pulumi.decodeString,
      ),
      unitKind: pulumi.decodeInput(map['unitKind'], pulumi.decodeString),
      updateUnitKindStrategy: pulumi.decodeOptionalInput(
        map['updateUnitKindStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
