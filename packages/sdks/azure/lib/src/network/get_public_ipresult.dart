// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPublicIP.
class const GetPublicIPResult({
  /// The allocation method for this IP address. Possible values are `Static` or `Dynamic`.
  final String? allocationMethod,

  /// The DDoS protection mode of the public IP.
  final String? ddosProtectionMode,

  /// The ID of DDoS protection plan associated with the public IP.
  final String? ddosProtectionPlanId,

  /// The label for the Domain Name.
  final String? domainNameLabel,

  /// Fully qualified domain name of the A DNS record associated with the public IP. This is the concatenation of the domainNameLabel and the regionalized DNS zone.
  final String? fqdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Specifies the timeout for the TCP idle connection.
  final int? idleTimeoutInMinutes,

  /// The IP address value that was allocated.
  final String? ipAddress,

  /// A mapping of tags to assigned to the resource.
  final Map<String, String>? ipTags,

  /// The IP version being used, for example `IPv4` or `IPv6`.
  final String? ipVersion,

  /// The region that this public ip exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The fully qualified domain name that resolves to this public IP address.
  final String? reverseFqdn,

  /// The SKU of the Public IP.
  final String? sku,

  /// A mapping of tags to assigned to the resource.
  final Map<String, String>? tags,

  /// A list of Availability Zones in which this Public IP is located.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationMethod': ?allocationMethod,
      'ddosProtectionMode': ?ddosProtectionMode,
      'ddosProtectionPlanId': ?ddosProtectionPlanId,
      'domainNameLabel': ?domainNameLabel,
      'fqdn': ?fqdn,
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'ipAddress': ?ipAddress,
      'ipTags': ?ipTags,
      'ipVersion': ?ipVersion,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'reverseFqdn': ?reverseFqdn,
      'sku': ?sku,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationMethod: pulumi.decodeOptional(
        map['allocationMethod'],
        pulumi.decodeString,
      ),
      ddosProtectionMode: pulumi.decodeOptional(
        map['ddosProtectionMode'],
        pulumi.decodeString,
      ),
      ddosProtectionPlanId: pulumi.decodeOptional(
        map['ddosProtectionPlanId'],
        pulumi.decodeString,
      ),
      domainNameLabel: pulumi.decodeOptional(
        map['domainNameLabel'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptional(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      ipTags: pulumi.decodeOptional(
        map['ipTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ipVersion: pulumi.decodeOptional(map['ipVersion'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      reverseFqdn: pulumi.decodeOptional(
        map['reverseFqdn'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
