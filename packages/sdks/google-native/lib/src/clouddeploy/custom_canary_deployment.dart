// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'phase_config.dart';

/// CustomCanaryDeployment represents the custom canary deployment configuration.
class const CustomCanaryDeployment({
  /// Configuration for each phase in the canary deployment in the order executed.
  required final pulumi.Input<List<PhaseConfig>> phaseConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phaseConfigs':
          pulumi.Input.mapInputValue<
            List<PhaseConfig>,
            List<Map<String, dynamic>>
          >(
            phaseConfigs,
            (value) =>
                pulumi.Input.encodeList<PhaseConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phaseConfigs: pulumi.decodeInput(
        map['phaseConfigs'],
        (value) => pulumi.decodeObjectList(value, PhaseConfig.fromMap),
      ),
    );
  }
}
