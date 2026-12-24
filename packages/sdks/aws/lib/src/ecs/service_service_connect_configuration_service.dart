// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_service_connect_configuration_service_client_alias.dart';
import 'service_service_connect_configuration_service_timeout.dart';
import 'service_service_connect_configuration_service_tls.dart';

class const ServiceServiceConnectConfigurationService({
  /// List of client aliases for this Service Connect service. You use these to assign names that can be used by client applications. For each service block where enabled is true, exactly one `clientAlias` with one `port` should be specified. See below.
  final pulumi.Input<
    List<ServiceServiceConnectConfigurationServiceClientAlias>?
  >?
  clientAlias,

  /// Name of the new AWS Cloud Map service that Amazon ECS creates for this Amazon ECS service.
  final pulumi.Input<String?>? discoveryName,

  /// Port number for the Service Connect proxy to listen on.
  final pulumi.Input<int?>? ingressPortOverride,

  /// Name of one of the `portMappings` from all the containers in the task definition of this Amazon ECS service.
  required final pulumi.Input<String> portName,

  /// Configuration timeouts for Service Connect
  final pulumi.Input<ServiceServiceConnectConfigurationServiceTimeout?>?
  timeout,

  /// Configuration for enabling TLS
  final pulumi.Input<ServiceServiceConnectConfigurationServiceTls?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientAlias':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceServiceConnectConfigurationServiceClientAlias>,
            List<Map<String, dynamic>>
          >(
            clientAlias,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceServiceConnectConfigurationServiceClientAlias,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discoveryName': ?discoveryName,
      'ingressPortOverride': ?ingressPortOverride,
      'portName': portName,
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceServiceConnectConfigurationServiceTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceServiceConnectConfigurationServiceTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientAlias: pulumi.decodeOptionalInput(
        map['clientAlias'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceServiceConnectConfigurationServiceClientAlias.fromMap,
        ),
      ),
      discoveryName: pulumi.decodeOptionalInput(
        map['discoveryName'],
        pulumi.decodeString,
      ),
      ingressPortOverride: pulumi.decodeOptionalInput(
        map['ingressPortOverride'],
        pulumi.decodeInt,
      ),
      portName: pulumi.decodeInput(map['portName'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        ServiceServiceConnectConfigurationServiceTimeout.fromMap,
      ),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        ServiceServiceConnectConfigurationServiceTls.fromMap,
      ),
    );
  }
}
