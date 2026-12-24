// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'risk_configuration_account_takeover_risk_configuration_actions_high_action.dart';
import 'risk_configuration_account_takeover_risk_configuration_actions_low_action.dart';
import 'risk_configuration_account_takeover_risk_configuration_actions_medium_action.dart';

class const RiskConfigurationAccountTakeoverRiskConfigurationActions({
  /// Action to take for a high risk. See action block below.
  final pulumi.Input<
    RiskConfigurationAccountTakeoverRiskConfigurationActionsHighAction?
  >?
  highAction,

  /// Action to take for a low risk. See action block below.
  final pulumi.Input<
    RiskConfigurationAccountTakeoverRiskConfigurationActionsLowAction?
  >?
  lowAction,

  /// Action to take for a medium risk. See action block below.
  final pulumi.Input<
    RiskConfigurationAccountTakeoverRiskConfigurationActionsMediumAction?
  >?
  mediumAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'highAction':
          ?pulumi.Input.mapOptionalInputValue<
            RiskConfigurationAccountTakeoverRiskConfigurationActionsHighAction,
            Map<String, dynamic>
          >(highAction, (value) => value.toMap()),
      'lowAction':
          ?pulumi.Input.mapOptionalInputValue<
            RiskConfigurationAccountTakeoverRiskConfigurationActionsLowAction,
            Map<String, dynamic>
          >(lowAction, (value) => value.toMap()),
      'mediumAction':
          ?pulumi.Input.mapOptionalInputValue<
            RiskConfigurationAccountTakeoverRiskConfigurationActionsMediumAction,
            Map<String, dynamic>
          >(mediumAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      highAction: pulumi.decodeOptionalObjectInput(
        map['highAction'],
        RiskConfigurationAccountTakeoverRiskConfigurationActionsHighAction
            .fromMap,
      ),
      lowAction: pulumi.decodeOptionalObjectInput(
        map['lowAction'],
        RiskConfigurationAccountTakeoverRiskConfigurationActionsLowAction
            .fromMap,
      ),
      mediumAction: pulumi.decodeOptionalObjectInput(
        map['mediumAction'],
        RiskConfigurationAccountTakeoverRiskConfigurationActionsMediumAction
            .fromMap,
      ),
    );
  }
}
