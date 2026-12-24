// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_type_enum_value_response.dart';
import 'tag_response.dart';

/// Definition of awsEc2Address
class const AwsEc2AddressPropertiesResponse({
  /// &lt;p&gt;The ID representing the allocation of the address.&lt;/p&gt;
  final pulumi.Input<String?>? allocationId,

  /// &lt;p&gt;The ID representing the association of the address with an instance.&lt;/p&gt;
  final pulumi.Input<String?>? associationId,

  /// &lt;p&gt;The carrier IP address associated. This option is only available for network interfaces which reside in a subnet in a Wavelength Zone (for example an EC2 instance). &lt;/p&gt;
  final pulumi.Input<String?>? carrierIp,

  /// &lt;p&gt;The customer-owned IP address.&lt;/p&gt;
  final pulumi.Input<String?>? customerOwnedIp,

  /// &lt;p&gt;The ID of the customer-owned address pool.&lt;/p&gt;
  final pulumi.Input<String?>? customerOwnedIpv4Pool,

  /// &lt;p&gt;The network (&lt;code&gt;vpc&lt;/code&gt;).&lt;/p&gt;
  final pulumi.Input<DomainTypeEnumValueResponse?>? domain,

  /// &lt;p&gt;The ID of the instance that the address is associated with (if any).&lt;/p&gt;
  final pulumi.Input<String?>? instanceId,

  /// &lt;p&gt;The name of the unique set of Availability Zones, Local Zones, or Wavelength Zones from which Amazon Web Services advertises IP addresses.&lt;/p&gt;
  final pulumi.Input<String?>? networkBorderGroup,

  /// &lt;p&gt;The ID of the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? networkInterfaceId,

  /// &lt;p&gt;The ID of the Amazon Web Services account that owns the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? networkInterfaceOwnerId,

  /// &lt;p&gt;The private IP address associated with the Elastic IP address.&lt;/p&gt;
  final pulumi.Input<String?>? privateIpAddress,

  /// &lt;p&gt;The Elastic IP address.&lt;/p&gt;
  final pulumi.Input<String?>? publicIp,

  /// &lt;p&gt;The ID of an address pool.&lt;/p&gt;
  final pulumi.Input<String?>? publicIpv4Pool,

  /// &lt;p&gt;Any tags assigned to the Elastic IP address.&lt;/p&gt;
  final pulumi.Input<List<TagResponse>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'associationId': ?associationId,
      'carrierIp': ?carrierIp,
      'customerOwnedIp': ?customerOwnedIp,
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'domain':
          ?pulumi.Input.mapOptionalInputValue<
            DomainTypeEnumValueResponse,
            Map<String, dynamic>
          >(domain, (value) => value.toMap()),
      'instanceId': ?instanceId,
      'networkBorderGroup': ?networkBorderGroup,
      'networkInterfaceId': ?networkInterfaceId,
      'networkInterfaceOwnerId': ?networkInterfaceOwnerId,
      'privateIpAddress': ?privateIpAddress,
      'publicIp': ?publicIp,
      'publicIpv4Pool': ?publicIpv4Pool,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptionalInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      carrierIp: pulumi.decodeOptionalInput(
        map['carrierIp'],
        pulumi.decodeString,
      ),
      customerOwnedIp: pulumi.decodeOptionalInput(
        map['customerOwnedIp'],
        pulumi.decodeString,
      ),
      customerOwnedIpv4Pool: pulumi.decodeOptionalInput(
        map['customerOwnedIpv4Pool'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalObjectInput(
        map['domain'],
        DomainTypeEnumValueResponse.fromMap,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      networkBorderGroup: pulumi.decodeOptionalInput(
        map['networkBorderGroup'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      networkInterfaceOwnerId: pulumi.decodeOptionalInput(
        map['networkInterfaceOwnerId'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeOptionalInput(
        map['publicIp'],
        pulumi.decodeString,
      ),
      publicIpv4Pool: pulumi.decodeOptionalInput(
        map['publicIpv4Pool'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
    );
  }
}
