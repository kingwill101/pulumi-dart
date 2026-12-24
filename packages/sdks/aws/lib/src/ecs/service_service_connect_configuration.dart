// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_service_connect_configuration_access_log_configuration.dart';
import 'service_service_connect_configuration_log_configuration.dart';
import 'service_service_connect_configuration_service.dart';

class const ServiceServiceConnectConfiguration({
  /// Configuration for Service Connect access logs. See below.
  final pulumi.Input<ServiceServiceConnectConfigurationAccessLogConfiguration?>?
  accessLogConfiguration,

  /// Whether to use Service Connect with this service.
  required final pulumi.Input<bool> enabled,

  /// Log configuration for the container. See below.
  final pulumi.Input<ServiceServiceConnectConfigurationLogConfiguration?>?
  logConfiguration,

  /// Namespace name or ARN of the `aws.servicediscovery.HttpNamespace` for use with Service Connect.
  final pulumi.Input<String?>? namespace,

  /// List of Service Connect service objects. See below.
  final pulumi.Input<List<ServiceServiceConnectConfigurationService>?>?
  services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceServiceConnectConfigurationAccessLogConfiguration,
            Map<String, dynamic>
          >(accessLogConfiguration, (value) => value.toMap()),
      'enabled': enabled,
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceServiceConnectConfigurationLogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'namespace': ?namespace,
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceServiceConnectConfigurationService>,
            List<Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceServiceConnectConfigurationService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLogConfiguration: pulumi.decodeOptionalObjectInput(
        map['accessLogConfiguration'],
        ServiceServiceConnectConfigurationAccessLogConfiguration.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        ServiceServiceConnectConfigurationLogConfiguration.fromMap,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceServiceConnectConfigurationService.fromMap,
        ),
      ),
    );
  }
}
