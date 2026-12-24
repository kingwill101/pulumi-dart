// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontend_ipconfiguration_properties.dart';

/// FrontendIP Configuration object for a load balancer.
class const FrontendIPConfiguration({
  /// name for the frontend IP configuration.
  required final pulumi.Input<String> name,

  /// properties for this frontendIPConfiguration
  required final pulumi.Input<FrontendIPConfigurationProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            FrontendIPConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        FrontendIPConfigurationProperties.fromMap,
      ),
    );
  }
}
