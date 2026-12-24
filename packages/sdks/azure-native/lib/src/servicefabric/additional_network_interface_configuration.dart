// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_configuration.dart';
import 'sub_resource.dart';

/// Specifies the settings for a network interface to attach to the node type.
class const AdditionalNetworkInterfaceConfiguration({
  /// Specifies the DSCP configuration to apply to the network interface.
  final pulumi.Input<SubResource?>? dscpConfiguration,

  /// Specifies whether the network interface is accelerated networking-enabled.
  final pulumi.Input<bool?>? enableAcceleratedNetworking,

  /// Specifies the IP configurations of the network interface.
  required final pulumi.Input<List<IpConfiguration>> ipConfigurations,

  /// Name of the network interface.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dscpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(dscpConfiguration, (value) => value.toMap()),
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<IpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<IpConfiguration, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dscpConfiguration: pulumi.decodeOptionalObjectInput(
        map['dscpConfiguration'],
        SubResource.fromMap,
      ),
      enableAcceleratedNetworking: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(value, IpConfiguration.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
