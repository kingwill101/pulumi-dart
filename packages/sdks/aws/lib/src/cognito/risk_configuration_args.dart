// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'risk_configuration_account_takeover_risk_configuration.dart';
import 'risk_configuration_compromised_credentials_risk_configuration.dart';
import 'risk_configuration_risk_exception_configuration.dart';

/// {@template pulumi_cognito_risk_configuration_risk_configuration_args_doc}
/// The set of arguments for RiskConfiguration.
/// {@endtemplate}
/// {@macro pulumi_cognito_risk_configuration_risk_configuration_args_doc}
class const RiskConfigurationArgs({
  /// The account takeover risk configuration. See details below.
  final pulumi.Input<RiskConfigurationAccountTakeoverRiskConfiguration?>?
  accountTakeoverRiskConfiguration,

  /// The app client ID. When the client ID is not provided, the same risk configuration is applied to all the clients in the User Pool.
  final pulumi.Input<String?>? clientId,

  /// The compromised credentials risk configuration. See details below.
  final pulumi.Input<RiskConfigurationCompromisedCredentialsRiskConfiguration?>?
  compromisedCredentialsRiskConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The configuration to override the risk decision. See details below.
  final pulumi.Input<RiskConfigurationRiskExceptionConfiguration?>?
  riskExceptionConfiguration,

  /// The user pool ID.
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountTakeoverRiskConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RiskConfigurationAccountTakeoverRiskConfiguration,
            Map<String, dynamic>
          >(accountTakeoverRiskConfiguration, (value) => value.toMap()),
      'clientId': ?clientId,
      'compromisedCredentialsRiskConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RiskConfigurationCompromisedCredentialsRiskConfiguration,
            Map<String, dynamic>
          >(compromisedCredentialsRiskConfiguration, (value) => value.toMap()),
      'region': ?region,
      'riskExceptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RiskConfigurationRiskExceptionConfiguration,
            Map<String, dynamic>
          >(riskExceptionConfiguration, (value) => value.toMap()),
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountTakeoverRiskConfiguration: pulumi.decodeOptionalObjectInput(
        map['accountTakeoverRiskConfiguration'],
        RiskConfigurationAccountTakeoverRiskConfiguration.fromMap,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      compromisedCredentialsRiskConfiguration: pulumi.decodeOptionalObjectInput(
        map['compromisedCredentialsRiskConfiguration'],
        RiskConfigurationCompromisedCredentialsRiskConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      riskExceptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['riskExceptionConfiguration'],
        RiskConfigurationRiskExceptionConfiguration.fromMap,
      ),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
