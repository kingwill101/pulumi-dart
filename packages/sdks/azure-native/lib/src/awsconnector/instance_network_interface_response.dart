// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_tracking_specification_response_response.dart';
import 'group_identifier_response.dart';
import 'instance_ipv4_prefix_response.dart';
import 'instance_ipv6_address_response.dart';
import 'instance_ipv6_prefix_response.dart';
import 'instance_network_interface_association_response.dart';
import 'instance_network_interface_attachment_response.dart';
import 'instance_private_ip_address_response.dart';
import 'network_interface_status_enum_value_response.dart';

/// Definition of InstanceNetworkInterface
class const InstanceNetworkInterfaceResponse({
  /// &lt;p&gt;The association information for an Elastic IPv4 associated with the network interface.&lt;/p&gt;
  final pulumi.Input<InstanceNetworkInterfaceAssociationResponse?>? association,

  /// &lt;p&gt;The network interface attachment.&lt;/p&gt;
  final pulumi.Input<InstanceNetworkInterfaceAttachmentResponse?>? attachment,

  /// &lt;p&gt;A security group connection tracking configuration that enables you to set the timeout for connection tracking on an Elastic network interface. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-connection-tracking.html#connection-tracking-timeouts'&gt;Connection tracking timeouts&lt;/a&gt; in the &lt;i&gt;Amazon Elastic Compute Cloud User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<ConnectionTrackingSpecificationResponseResponse?>?
  connectionTrackingConfiguration,

  /// &lt;p&gt;The description.&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;The security groups.&lt;/p&gt;
  final pulumi.Input<List<GroupIdentifierResponse>?>? groups,

  /// &lt;p&gt;The type of network interface.&lt;/p&gt; &lt;p&gt;Valid values: &lt;code&gt;interface&lt;/code&gt; | &lt;code&gt;efa&lt;/code&gt; | &lt;code&gt;trunk&lt;/code&gt; &lt;/p&gt;
  final pulumi.Input<String?>? interfaceType,

  /// &lt;p&gt;The IPv4 delegated prefixes that are assigned to the network interface.&lt;/p&gt;
  final pulumi.Input<List<InstanceIpv4PrefixResponse>?>? ipv4Prefixes,

  /// &lt;p&gt;The IPv6 addresses associated with the network interface.&lt;/p&gt;
  final pulumi.Input<List<InstanceIpv6AddressResponse>?>? ipv6Addresses,

  /// &lt;p&gt;The IPv6 delegated prefixes that are assigned to the network interface.&lt;/p&gt;
  final pulumi.Input<List<InstanceIpv6PrefixResponse>?>? ipv6Prefixes,

  /// &lt;p&gt;The MAC address.&lt;/p&gt;
  final pulumi.Input<String?>? macAddress,

  /// &lt;p&gt;The ID of the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? networkInterfaceId,

  /// &lt;p&gt;The ID of the Amazon Web Services account that created the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? ownerId,

  /// &lt;p&gt;The private DNS name.&lt;/p&gt;
  final pulumi.Input<String?>? privateDnsName,

  /// &lt;p&gt;The IPv4 address of the network interface within the subnet.&lt;/p&gt;
  final pulumi.Input<String?>? privateIpAddress,

  /// &lt;p&gt;The private IPv4 addresses associated with the network interface.&lt;/p&gt;
  final pulumi.Input<List<InstancePrivateIpAddressResponse>?>?
  privateIpAddresses,

  /// &lt;p&gt;Indicates whether source/destination checking is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? sourceDestCheck,

  /// &lt;p&gt;The status of the network interface.&lt;/p&gt;
  final pulumi.Input<NetworkInterfaceStatusEnumValueResponse?>? status,

  /// &lt;p&gt;The ID of the subnet.&lt;/p&gt;
  final pulumi.Input<String?>? subnetId,

  /// &lt;p&gt;The ID of the VPC.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'association':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceNetworkInterfaceAssociationResponse,
            Map<String, dynamic>
          >(association, (value) => value.toMap()),
      'attachment':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceNetworkInterfaceAttachmentResponse,
            Map<String, dynamic>
          >(attachment, (value) => value.toMap()),
      'connectionTrackingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionTrackingSpecificationResponseResponse,
            Map<String, dynamic>
          >(connectionTrackingConfiguration, (value) => value.toMap()),
      'description': ?description,
      'groups':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupIdentifierResponse>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<
                  GroupIdentifierResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interfaceType': ?interfaceType,
      'ipv4Prefixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceIpv4PrefixResponse>,
            List<Map<String, dynamic>>
          >(
            ipv4Prefixes,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceIpv4PrefixResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6Addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceIpv6AddressResponse>,
            List<Map<String, dynamic>>
          >(
            ipv6Addresses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceIpv6AddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6Prefixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceIpv6PrefixResponse>,
            List<Map<String, dynamic>>
          >(
            ipv6Prefixes,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceIpv6PrefixResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'macAddress': ?macAddress,
      'networkInterfaceId': ?networkInterfaceId,
      'ownerId': ?ownerId,
      'privateDnsName': ?privateDnsName,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstancePrivateIpAddressResponse>,
            List<Map<String, dynamic>>
          >(
            privateIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  InstancePrivateIpAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceDestCheck': ?sourceDestCheck,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceStatusEnumValueResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'subnetId': ?subnetId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      association: pulumi.decodeOptionalObjectInput(
        map['association'],
        InstanceNetworkInterfaceAssociationResponse.fromMap,
      ),
      attachment: pulumi.decodeOptionalObjectInput(
        map['attachment'],
        InstanceNetworkInterfaceAttachmentResponse.fromMap,
      ),
      connectionTrackingConfiguration: pulumi.decodeOptionalObjectInput(
        map['connectionTrackingConfiguration'],
        ConnectionTrackingSpecificationResponseResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) =>
            pulumi.decodeObjectList(value, GroupIdentifierResponse.fromMap),
      ),
      interfaceType: pulumi.decodeOptionalInput(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      ipv4Prefixes: pulumi.decodeOptionalInput(
        map['ipv4Prefixes'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceIpv4PrefixResponse.fromMap),
      ),
      ipv6Addresses: pulumi.decodeOptionalInput(
        map['ipv6Addresses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceIpv6AddressResponse.fromMap),
      ),
      ipv6Prefixes: pulumi.decodeOptionalInput(
        map['ipv6Prefixes'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceIpv6PrefixResponse.fromMap),
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      privateDnsName: pulumi.decodeOptionalInput(
        map['privateDnsName'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeOptionalInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          InstancePrivateIpAddressResponse.fromMap,
        ),
      ),
      sourceDestCheck: pulumi.decodeOptionalInput(
        map['sourceDestCheck'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        NetworkInterfaceStatusEnumValueResponse.fromMap,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
