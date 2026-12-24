// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_deployment_config_auto_rollback_configuration_alarm.dart';

class const EndpointDeploymentConfigAutoRollbackConfiguration({
  /// List of CloudWatch alarms in your account that are configured to monitor metrics on an endpoint. If any alarms are tripped during a deployment, SageMaker AI rolls back the deployment. See Alarms.
  final pulumi.Input<
    List<EndpointDeploymentConfigAutoRollbackConfigurationAlarm>?
  >?
  alarms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarms':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeploymentConfigAutoRollbackConfigurationAlarm>,
            List<Map<String, dynamic>>
          >(
            alarms,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeploymentConfigAutoRollbackConfigurationAlarm,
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
          EndpointDeploymentConfigAutoRollbackConfigurationAlarm.fromMap,
        ),
      ),
    );
  }
}
