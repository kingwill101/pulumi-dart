// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_delivery_configuration_log_configuration.dart';

/// {@template pulumi_cognito_log_delivery_configuration_log_delivery_configuration_args_doc}
/// The set of arguments for LogDeliveryConfiguration.
/// {@endtemplate}
/// {@macro pulumi_cognito_log_delivery_configuration_log_delivery_configuration_args_doc}
class const LogDeliveryConfigurationArgs({
  /// Configuration block for log delivery. At least one configuration block is required. See Log Configurations below.
  required final pulumi.Input<List<LogDeliveryConfigurationLogConfiguration>>
  logConfigurations,

  /// The AWS region.
  final pulumi.Input<String?>? region,

  /// The ID of the user pool for which to configure log delivery.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logConfigurations':
          pulumi.Input.mapInputValue<
            List<LogDeliveryConfigurationLogConfiguration>,
            List<Map<String, dynamic>>
          >(
            logConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  LogDeliveryConfigurationLogConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logConfigurations: pulumi.decodeInput(
        map['logConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          LogDeliveryConfigurationLogConfiguration.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
