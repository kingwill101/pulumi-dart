// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_network_interface_association.dart';

/// Definition of InstancePrivateIpAddress
class const InstancePrivateIpAddress({
  /// &lt;p&gt;The association information for an Elastic IP address for the network interface.&lt;/p&gt;
  final pulumi.Input<InstanceNetworkInterfaceAssociation?>? association,

  /// &lt;p&gt;Indicates whether this IPv4 address is the primary private IP address of the network interface.&lt;/p&gt;
  final pulumi.Input<bool?>? primary,

  /// &lt;p&gt;The private IPv4 DNS name.&lt;/p&gt;
  final pulumi.Input<String?>? privateDnsName,

  /// &lt;p&gt;The private IPv4 address of the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? privateIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'association':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceNetworkInterfaceAssociation,
            Map<String, dynamic>
          >(association, (value) => value.toMap()),
      'primary': ?primary,
      'privateDnsName': ?privateDnsName,
      'privateIpAddress': ?privateIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      association: pulumi.decodeOptionalObjectInput(
        map['association'],
        InstanceNetworkInterfaceAssociation.fromMap,
      ),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateDnsName: pulumi.decodeOptionalInput(
        map['privateDnsName'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
