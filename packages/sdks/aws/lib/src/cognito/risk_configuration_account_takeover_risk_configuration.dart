// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'risk_configuration_account_takeover_risk_configuration_actions.dart';
import 'risk_configuration_account_takeover_risk_configuration_notify_configuration.dart';

class const RiskConfigurationAccountTakeoverRiskConfiguration({
  /// Account takeover risk configuration actions. See details below.
  required final pulumi.Input<
    RiskConfigurationAccountTakeoverRiskConfigurationActions
  >
  actions,

  /// The notify configuration used to construct email notifications. See details below.
  final pulumi.Input<
    RiskConfigurationAccountTakeoverRiskConfigurationNotifyConfiguration?
  >?
  notifyConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            RiskConfigurationAccountTakeoverRiskConfigurationActions,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'notifyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RiskConfigurationAccountTakeoverRiskConfigurationNotifyConfiguration,
            Map<String, dynamic>
          >(notifyConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeObjectInput(
        map['actions'],
        RiskConfigurationAccountTakeoverRiskConfigurationActions.fromMap,
      ),
      notifyConfiguration: pulumi.decodeOptionalObjectInput(
        map['notifyConfiguration'],
        RiskConfigurationAccountTakeoverRiskConfigurationNotifyConfiguration
            .fromMap,
      ),
    );
  }
}
