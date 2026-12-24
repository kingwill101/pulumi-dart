// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_template_network_interface_connection_tracking_specification.dart';

class const GetLaunchTemplateNetworkInterface({
  required final pulumi.Input<String> associateCarrierIpAddress,
  final pulumi.Input<bool?>? associatePublicIpAddress,
  required final pulumi.Input<
    List<GetLaunchTemplateNetworkInterfaceConnectionTrackingSpecification>
  >
  connectionTrackingSpecifications,
  final pulumi.Input<bool?>? deleteOnTermination,
  required final pulumi.Input<String> description,
  required final pulumi.Input<int> deviceIndex,
  required final pulumi.Input<int> enaQueueCount,
  required final pulumi.Input<String> interfaceType,
  required final pulumi.Input<int> ipv4AddressCount,
  required final pulumi.Input<List<String>> ipv4Addresses,
  required final pulumi.Input<int> ipv4PrefixCount,
  required final pulumi.Input<List<String>> ipv4Prefixes,
  required final pulumi.Input<int> ipv6AddressCount,
  required final pulumi.Input<List<String>> ipv6Addresses,
  required final pulumi.Input<int> ipv6PrefixCount,
  required final pulumi.Input<List<String>> ipv6Prefixes,
  required final pulumi.Input<int> networkCardIndex,
  required final pulumi.Input<String> networkInterfaceId,
  required final pulumi.Input<String> primaryIpv6,
  required final pulumi.Input<String> privateIpAddress,
  required final pulumi.Input<List<String>> securityGroups,
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associateCarrierIpAddress': associateCarrierIpAddress,
      'associatePublicIpAddress': ?associatePublicIpAddress,
      'connectionTrackingSpecifications':
          pulumi.Input.mapInputValue<
            List<
              GetLaunchTemplateNetworkInterfaceConnectionTrackingSpecification
            >,
            List<Map<String, dynamic>>
          >(
            connectionTrackingSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateNetworkInterfaceConnectionTrackingSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deleteOnTermination': ?deleteOnTermination,
      'description': description,
      'deviceIndex': deviceIndex,
      'enaQueueCount': enaQueueCount,
      'interfaceType': interfaceType,
      'ipv4AddressCount': ipv4AddressCount,
      'ipv4Addresses': ipv4Addresses,
      'ipv4PrefixCount': ipv4PrefixCount,
      'ipv4Prefixes': ipv4Prefixes,
      'ipv6AddressCount': ipv6AddressCount,
      'ipv6Addresses': ipv6Addresses,
      'ipv6PrefixCount': ipv6PrefixCount,
      'ipv6Prefixes': ipv6Prefixes,
      'networkCardIndex': networkCardIndex,
      'networkInterfaceId': networkInterfaceId,
      'primaryIpv6': primaryIpv6,
      'privateIpAddress': privateIpAddress,
      'securityGroups': securityGroups,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associateCarrierIpAddress: pulumi.decodeInput(
        map['associateCarrierIpAddress'],
        pulumi.decodeString,
      ),
      associatePublicIpAddress: pulumi.decodeOptionalInput(
        map['associatePublicIpAddress'],
        pulumi.decodeBool,
      ),
      connectionTrackingSpecifications: pulumi.decodeInput(
        map['connectionTrackingSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateNetworkInterfaceConnectionTrackingSpecification
              .fromMap,
        ),
      ),
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      deviceIndex: pulumi.decodeInput(map['deviceIndex'], pulumi.decodeInt),
      enaQueueCount: pulumi.decodeInput(map['enaQueueCount'], pulumi.decodeInt),
      interfaceType: pulumi.decodeInput(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      ipv4AddressCount: pulumi.decodeInput(
        map['ipv4AddressCount'],
        pulumi.decodeInt,
      ),
      ipv4Addresses: pulumi.decodeInput(
        map['ipv4Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv4PrefixCount: pulumi.decodeInput(
        map['ipv4PrefixCount'],
        pulumi.decodeInt,
      ),
      ipv4Prefixes: pulumi.decodeInput(
        map['ipv4Prefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6AddressCount: pulumi.decodeInput(
        map['ipv6AddressCount'],
        pulumi.decodeInt,
      ),
      ipv6Addresses: pulumi.decodeInput(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6PrefixCount: pulumi.decodeInput(
        map['ipv6PrefixCount'],
        pulumi.decodeInt,
      ),
      ipv6Prefixes: pulumi.decodeInput(
        map['ipv6Prefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkCardIndex: pulumi.decodeInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      primaryIpv6: pulumi.decodeInput(map['primaryIpv6'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      securityGroups: pulumi.decodeInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
