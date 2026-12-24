// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_component_deployment_config_auto_rollback_configuration_alarm.dart';

class const InferenceComponentDeploymentConfigAutoRollbackConfiguration({
  /// List of CloudWatch alarms that trigger rollback. See `alarms` Block.
  final pulumi.Input<
    List<InferenceComponentDeploymentConfigAutoRollbackConfigurationAlarm>?
  >?
  alarms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarms':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InferenceComponentDeploymentConfigAutoRollbackConfigurationAlarm
            >,
            List<Map<String, dynamic>>
          >(
            alarms,
            (value) =>
                pulumi.Input.encodeList<
                  InferenceComponentDeploymentConfigAutoRollbackConfigurationAlarm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarms: pulumi.decodeOptionalInput(
        map['alarms'],
        (value) => pulumi.decodeObjectList(
          value,
          InferenceComponentDeploymentConfigAutoRollbackConfigurationAlarm
              .fromMap,
        ),
      ),
    );
  }
}
