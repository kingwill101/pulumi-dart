// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'phase_config_response.dart';

/// CustomCanaryDeployment represents the custom canary deployment configuration.
class const CustomCanaryDeploymentResponse({
  /// Configuration for each phase in the canary deployment in the order executed.
  required final pulumi.Input<List<PhaseConfigResponse>> phaseConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phaseConfigs':
          pulumi.Input.mapInputValue<
            List<PhaseConfigResponse>,
            List<Map<String, dynamic>>
          >(
            phaseConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PhaseConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phaseConfigs: pulumi.decodeInput(
        map['phaseConfigs'],
        (value) => pulumi.decodeObjectList(value, PhaseConfigResponse.fromMap),
      ),
    );
  }
}
