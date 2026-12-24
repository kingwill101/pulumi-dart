// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_configuration.dart';

/// Frontend setting for Firewall
class const FrontendSetting({
  /// Backend configurations
  required final pulumi.Input<EndpointConfiguration> backendConfiguration,

  /// Frontend configurations
  required final pulumi.Input<EndpointConfiguration> frontendConfiguration,

  /// Settings name
  required final pulumi.Input<String> name,

  /// Protocol Type
  required final pulumi.Input<dynamic> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendConfiguration':
          pulumi.Input.mapInputValue<
            EndpointConfiguration,
            Map<String, dynamic>
          >(backendConfiguration, (value) => value.toMap()),
      'frontendConfiguration':
          pulumi.Input.mapInputValue<
            EndpointConfiguration,
            Map<String, dynamic>
          >(frontendConfiguration, (value) => value.toMap()),
      'name': name,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendConfiguration: pulumi.decodeObjectInput(
        map['backendConfiguration'],
        EndpointConfiguration.fromMap,
      ),
      frontendConfiguration: pulumi.decodeObjectInput(
        map['frontendConfiguration'],
        EndpointConfiguration.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], (value) => value),
    );
  }
}
