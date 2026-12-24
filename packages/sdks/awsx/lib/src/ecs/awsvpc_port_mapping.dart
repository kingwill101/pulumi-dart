// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_port_range.dart';
import 'port_mapping_app_protocol.dart';
import 'port_mapping_protocol.dart';

class const AwsvpcPortMapping({
  /// The application protocol used by ECS Service Connect.
  final pulumi.Input<PortMappingAppProtocol?>? appProtocol,

  /// The port number exposed by the container.
  ///
  /// Do not set this property when `containerPortRange` is set.
  final pulumi.Input<double?>? containerPort,

  /// A range of container ports with inclusive `start` and `end` values.
  ///
  /// Do not set this property when `containerPort` is set. ECS maps the host port range to the same
  /// container port range.
  final pulumi.Input<ContainerPortRange?>? containerPortRange,

  /// The name used by ECS Service Connect and VPC Lattice.
  final pulumi.Input<String?>? name,

  /// The protocol used for the port mapping.
  ///
  /// Default - 'tcp'
  final pulumi.Input<PortMappingProtocol?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appProtocol':
          ?pulumi.Input.mapOptionalInputValue<PortMappingAppProtocol, String>(
            appProtocol,
            (value) => value.wireValue,
          ),
      'containerPort': ?containerPort,
      'containerPortRange':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerPortRange,
            Map<String, dynamic>
          >(containerPortRange, (value) => value.toMap()),
      'name': ?name,
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<PortMappingProtocol, String>(
            protocol,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appProtocol: pulumi.decodeEnumOptionalInput(
        map['appProtocol'],
        PortMappingAppProtocol.fromValue,
      ),
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeNumber,
      ),
      containerPortRange: pulumi.decodeOptionalObjectInput(
        map['containerPortRange'],
        ContainerPortRange.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeEnumOptionalInput(
        map['protocol'],
        PortMappingProtocol.fromValue,
      ),
    );
  }
}
