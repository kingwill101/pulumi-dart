// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bastion_host_ip_configuration.dart';

/// Result data returned by getBastionHost.
class const GetBastionHostResult({
  /// Is Copy/Paste feature enabled for the Bastion Host.
  final bool? copyPasteEnabled,

  /// The FQDN for the Bastion Host.
  final String? dnsName,

  /// Is File Copy feature enabled for the Bastion Host.
  final bool? fileCopyEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `ipConfiguration` block as defined below.
  final List<GetBastionHostIpConfiguration>? ipConfigurations,

  /// Is IP Connect feature enabled for the Bastion Host.
  final bool? ipConnectEnabled,

  /// The Azure Region where the Bastion Host exists.
  final String? location,

  /// The name of the IP configuration.
  final String? name,

  /// Whether Private-Only deployment is enabled for the Bastion Host.
  final bool? privateOnlyEnabled,
  final String? resourceGroupName,

  /// The number of scale units provisioned for the Bastion Host.
  final int? scaleUnits,

  /// Is Session Recording feature enabled for the Bastion Host.
  final bool? sessionRecordingEnabled,

  /// Is Shareable Link feature enabled for the Bastion Host.
  final bool? shareableLinkEnabled,

  /// The SKU of the Bastion Host.
  final String? sku,

  /// A mapping of tags assigned to the Bastion Host.
  final Map<String, String>? tags,

  /// Is Tunneling feature enabled for the Bastion Host.
  final bool? tunnelingEnabled,

  /// A list of Availability Zones in which this Bastion Host is located.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyPasteEnabled': ?copyPasteEnabled,
      'dnsName': ?dnsName,
      'fileCopyEnabled': ?fileCopyEnabled,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBastionHostIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipConnectEnabled': ?ipConnectEnabled,
      'location': ?location,
      'name': ?name,
      'privateOnlyEnabled': ?privateOnlyEnabled,
      'resourceGroupName': ?resourceGroupName,
      'scaleUnits': ?scaleUnits,
      'sessionRecordingEnabled': ?sessionRecordingEnabled,
      'shareableLinkEnabled': ?shareableLinkEnabled,
      'sku': ?sku,
      'tags': ?tags,
      'tunnelingEnabled': ?tunnelingEnabled,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyPasteEnabled: pulumi.decodeOptional(
        map['copyPasteEnabled'],
        pulumi.decodeBool,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      fileCopyEnabled: pulumi.decodeOptional(
        map['fileCopyEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBastionHostIpConfiguration.fromMap,
        ),
      ),
      ipConnectEnabled: pulumi.decodeOptional(
        map['ipConnectEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateOnlyEnabled: pulumi.decodeOptional(
        map['privateOnlyEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scaleUnits: pulumi.decodeOptional(map['scaleUnits'], pulumi.decodeInt),
      sessionRecordingEnabled: pulumi.decodeOptional(
        map['sessionRecordingEnabled'],
        pulumi.decodeBool,
      ),
      shareableLinkEnabled: pulumi.decodeOptional(
        map['shareableLinkEnabled'],
        pulumi.decodeBool,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tunnelingEnabled: pulumi.decodeOptional(
        map['tunnelingEnabled'],
        pulumi.decodeBool,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
