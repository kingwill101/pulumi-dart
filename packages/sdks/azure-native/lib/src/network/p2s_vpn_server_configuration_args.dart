// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'p2_svpn_server_configuration_properties.dart';

/// {@template pulumi_network_p2s_vpn_server_configuration_args_doc}
/// The set of arguments for P2sVpnServerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_p2s_vpn_server_configuration_args_doc}
class const P2sVpnServerConfigurationArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The name of the P2SVpnServerConfiguration.
  final pulumi.Input<String?>? p2SVpnServerConfigurationName,

  /// Properties of the P2SVpnServer configuration.
  final pulumi.Input<P2SVpnServerConfigurationProperties?>? properties,

  /// The resource group name of the VirtualWan.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualWan.
  required final pulumi.Input<String> virtualWanName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'p2SVpnServerConfigurationName': ?p2SVpnServerConfigurationName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            P2SVpnServerConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'virtualWanName': virtualWanName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      p2SVpnServerConfigurationName: pulumi.decodeOptionalInput(
        map['p2SVpnServerConfigurationName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        P2SVpnServerConfigurationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualWanName: pulumi.decodeInput(
        map['virtualWanName'],
        pulumi.decodeString,
      ),
    );
  }
}
