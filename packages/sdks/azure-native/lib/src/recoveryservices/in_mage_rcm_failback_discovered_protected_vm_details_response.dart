// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageRcmFailback discovered VM details.
class const InMageRcmFailbackDiscoveredProtectedVmDetailsResponse({
  /// The SDS created timestamp.
  required final pulumi.Input<String> createdTimestamp,

  /// The list of datastores.
  required final pulumi.Input<List<String>> datastores,

  /// The list of IP addresses.
  required final pulumi.Input<List<String>> ipAddresses,

  /// A value indicating whether the VM is deleted.
  required final pulumi.Input<bool> isDeleted,

  /// The last time when SDS information discovered in SRS.
  required final pulumi.Input<String> lastDiscoveryTimeInUtc,

  /// The VM's OS name.
  required final pulumi.Input<String> osName,

  /// The VM power status.
  required final pulumi.Input<String> powerStatus,

  /// The SDS updated timestamp.
  required final pulumi.Input<String> updatedTimestamp,

  /// The VCenter fqdn.
  required final pulumi.Input<String> vCenterFqdn,

  /// The VCenter Id.
  required final pulumi.Input<String> vCenterId,

  /// The VM fqdn.
  required final pulumi.Input<String> vmFqdn,

  /// The VMware tools status.
  required final pulumi.Input<String> vmwareToolsStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTimestamp': createdTimestamp,
      'datastores': datastores,
      'ipAddresses': ipAddresses,
      'isDeleted': isDeleted,
      'lastDiscoveryTimeInUtc': lastDiscoveryTimeInUtc,
      'osName': osName,
      'powerStatus': powerStatus,
      'updatedTimestamp': updatedTimestamp,
      'vCenterFqdn': vCenterFqdn,
      'vCenterId': vCenterId,
      'vmFqdn': vmFqdn,
      'vmwareToolsStatus': vmwareToolsStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTimestamp: pulumi.decodeInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      datastores: pulumi.decodeInput(
        map['datastores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isDeleted: pulumi.decodeInput(map['isDeleted'], pulumi.decodeBool),
      lastDiscoveryTimeInUtc: pulumi.decodeInput(
        map['lastDiscoveryTimeInUtc'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeInput(map['osName'], pulumi.decodeString),
      powerStatus: pulumi.decodeInput(map['powerStatus'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
      vCenterFqdn: pulumi.decodeInput(map['vCenterFqdn'], pulumi.decodeString),
      vCenterId: pulumi.decodeInput(map['vCenterId'], pulumi.decodeString),
      vmFqdn: pulumi.decodeInput(map['vmFqdn'], pulumi.decodeString),
      vmwareToolsStatus: pulumi.decodeInput(
        map['vmwareToolsStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
