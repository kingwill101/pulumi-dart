// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_delivery_configuration_log_configuration.dart';

/// Input properties used for looking up and filtering LogDeliveryConfiguration resources.
class const LogDeliveryConfigurationState({
  /// Configuration block for log delivery. At least one configuration block is required. See Log Configurations below.
  final pulumi.Input<List<LogDeliveryConfigurationLogConfiguration>?>?
  logConfigurations,

  /// The AWS region.
  final pulumi.Input<String?>? region,

  /// The ID of the user pool for which to configure log delivery.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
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
      'userPoolId': ?userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logConfigurations: pulumi.decodeOptionalInput(
        map['logConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          LogDeliveryConfigurationLogConfiguration.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeOptionalInput(
        map['userPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
