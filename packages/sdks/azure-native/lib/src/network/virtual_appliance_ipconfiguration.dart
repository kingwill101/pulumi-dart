// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_appliance_ipconfiguration_properties.dart';

/// Represents a single IP configuration.
class const VirtualApplianceIPConfiguration({
  /// Name of the IP configuration.
  final pulumi.Input<String?>? name,

  /// Represents a single IP configuration properties.
  final pulumi.Input<VirtualApplianceIPConfigurationProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualApplianceIPConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualApplianceIPConfigurationProperties.fromMap,
      ),
    );
  }
}
