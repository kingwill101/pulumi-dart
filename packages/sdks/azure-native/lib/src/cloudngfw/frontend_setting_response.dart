// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_configuration_response.dart';

/// Frontend setting for Firewall
class const FrontendSettingResponse({
  /// Backend configurations
  required final pulumi.Input<EndpointConfigurationResponse>
  backendConfiguration,

  /// Frontend configurations
  required final pulumi.Input<EndpointConfigurationResponse>
  frontendConfiguration,

  /// Settings name
  required final pulumi.Input<String> name,

  /// Protocol Type
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendConfiguration':
          pulumi.Input.mapInputValue<
            EndpointConfigurationResponse,
            Map<String, dynamic>
          >(backendConfiguration, (value) => value.toMap()),
      'frontendConfiguration':
          pulumi.Input.mapInputValue<
            EndpointConfigurationResponse,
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
        EndpointConfigurationResponse.fromMap,
      ),
      frontendConfiguration: pulumi.decodeObjectInput(
        map['frontendConfiguration'],
        EndpointConfigurationResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
