// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'risk_configuration_compromised_credentials_risk_configuration_actions.dart';

class const RiskConfigurationCompromisedCredentialsRiskConfiguration({
  /// The compromised credentials risk configuration actions. See details below.
  required final pulumi.Input<
    RiskConfigurationCompromisedCredentialsRiskConfigurationActions
  >
  actions,

  /// Perform the action for these events. The default is to perform all events if no event filter is specified. Valid values are `SIGN_IN`, `PASSWORD_CHANGE`, and `SIGN_UP`.
  final pulumi.Input<List<String>?>? eventFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            RiskConfigurationCompromisedCredentialsRiskConfigurationActions,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'eventFilters': ?eventFilters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeObjectInput(
        map['actions'],
        RiskConfigurationCompromisedCredentialsRiskConfigurationActions.fromMap,
      ),
      eventFilters: pulumi.decodeOptionalInput(
        map['eventFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
