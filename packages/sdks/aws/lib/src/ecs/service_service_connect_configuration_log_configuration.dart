// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_service_connect_configuration_log_configuration_secret_option.dart';

class const ServiceServiceConnectConfigurationLogConfiguration({
  /// Log driver to use for the container.
  required final pulumi.Input<String> logDriver,

  /// Configuration options to send to the log driver.
  final pulumi.Input<Map<String, String>?>? options,

  /// Secrets to pass to the log configuration. See below.
  final pulumi.Input<
    List<ServiceServiceConnectConfigurationLogConfigurationSecretOption>?
  >?
  secretOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDriver': logDriver,
      'options': ?options,
      'secretOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServiceServiceConnectConfigurationLogConfigurationSecretOption
            >,
            List<Map<String, dynamic>>
          >(
            secretOptions,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceServiceConnectConfigurationLogConfigurationSecretOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDriver: pulumi.decodeInput(map['logDriver'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      secretOptions: pulumi.decodeOptionalInput(
        map['secretOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceServiceConnectConfigurationLogConfigurationSecretOption
              .fromMap,
        ),
      ),
    );
  }
}
