// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_feature_error_response_gkehub_v1beta.dart';

/// Base state for fleet observability feature.
class const FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1beta({
  /// The high-level, machine-readable status of this Feature.
  required final pulumi.Input<String> code,

  /// Errors after reconciling the monitoring and logging feature if the code is not OK.
  required final pulumi.Input<
    List<FleetObservabilityFeatureErrorResponseGkehubV1beta>
  >
  errors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'errors':
          pulumi.Input.mapInputValue<
            List<FleetObservabilityFeatureErrorResponseGkehubV1beta>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  FleetObservabilityFeatureErrorResponseGkehubV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          FleetObservabilityFeatureErrorResponseGkehubV1beta.fromMap,
        ),
      ),
    );
  }
}
