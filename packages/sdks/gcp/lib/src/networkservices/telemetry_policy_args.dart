// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_policy_metrics_configuration.dart';
import 'telemetry_policy_telemetry_target.dart';
import 'telemetry_policy_tracing_configuration.dart';

/// {@template pulumi_networkservices_telemetry_policy_telemetry_policy_args_doc}
/// The set of arguments for TelemetryPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkservices_telemetry_policy_telemetry_policy_args_doc}
class const TelemetryPolicyArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Provides a human-readable name for the policy.
  final pulumi.Input<String?>? displayName,

  /// Set of label tags associated with the TelemetryPolicy resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Location (region) of the TelemetryPolicy resource to be created. Defaults to 'global'.
  final pulumi.Input<String?>? location,

  /// Specifies the top-level configuration block within the telemetry policy that contains all the settings for how metrics will be applied to the target resources.
  /// Structure is documented below.
  final pulumi.Input<TelemetryPolicyMetricsConfiguration?>?
  metricsConfiguration,

  /// Short name of the TelemetryPolicy resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specifies the set of targets to which this telemetry policy applies.
  /// Structure is documented below.
  required final pulumi.Input<TelemetryPolicyTelemetryTarget> telemetryTarget,

  /// Specifies the top-level configuration block within the telemetry policy that contains all the settings for how tracing will be applied to the target resources.
  /// Structure is documented below.
  final pulumi.Input<TelemetryPolicyTracingConfiguration?>?
  tracingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': ?location,
      'metricsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryPolicyMetricsConfiguration,
            Map<String, dynamic>
          >(metricsConfiguration, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'telemetryTarget':
          pulumi.Input.mapInputValue<
            TelemetryPolicyTelemetryTarget,
            Map<String, dynamic>
          >(telemetryTarget, (value) => value.toMap()),
      'tracingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryPolicyTracingConfiguration,
            Map<String, dynamic>
          >(tracingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metricsConfiguration: pulumi.decodeOptionalObjectInput(
        map['metricsConfiguration'],
        TelemetryPolicyMetricsConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      telemetryTarget: pulumi.decodeObjectInput(
        map['telemetryTarget'],
        TelemetryPolicyTelemetryTarget.fromMap,
      ),
      tracingConfiguration: pulumi.decodeOptionalObjectInput(
        map['tracingConfiguration'],
        TelemetryPolicyTracingConfiguration.fromMap,
      ),
    );
  }
}
