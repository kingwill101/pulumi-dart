// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_network.dart';
import 'server_public_net.dart';

/// Input properties used for looking up and filtering Server resources.
class const ServerState({
  /// Unused attribute, consider removing it from your configuration.
  final pulumi.Input<bool?>? allowDeprecatedImages,

  /// (string) The backup window of the server, if enabled.
  final pulumi.Input<String?>? backupWindow,

  /// Enable or disable backups.
  final pulumi.Input<bool?>? backups,

  /// The datacenter name to create the server in. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-datacenters-are-there) for more details about datacenters.
  final pulumi.Input<String?>? datacenter,

  /// Enable or disable delete protection (Needs to be the same as `rebuildProtection`). See "Delete Protection" in the Provider Docs for details.
  final pulumi.Input<bool?>? deleteProtection,

  /// Firewall IDs the server should be attached to on creation.
  final pulumi.Input<List<int>?>? firewallIds,

  /// Ignores any updates
  /// to the `firewallIds` argument which were received from the server.
  /// This should not be used in normal cases. See the documentation of the
  /// `hcloud.FirewallAttachment` resource for a reason to use this
  /// argument.
  final pulumi.Input<bool?>? ignoreRemoteFirewallIds,

  /// Name or ID of the image the server is created from. **Note** the `image` property is only required when using the resource to create servers. As the Hetzner Cloud API may return servers without an image ID set it is not marked as required in the Terraform Provider itself. Thus, users will get an error from the underlying client library if they forget to set the property and try to create a server.
  final pulumi.Input<String?>? image,

  /// (string) The IPv4 address.
  final pulumi.Input<String?>? ipv4Address,

  /// (string) The first IPv6 address of the assigned network.
  final pulumi.Input<String?>? ipv6Address,

  /// (string) The IPv6 network.
  final pulumi.Input<String?>? ipv6Network,

  /// ID or Name of an ISO image to mount.
  final pulumi.Input<String?>? iso,

  /// If true, do not upgrade the disk. This allows downgrading the server type later.
  final pulumi.Input<bool?>? keepDisk,

  /// User-defined labels (key-value pairs) should be created with.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location name to create the server in. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? location,

  /// Name of the server to create (must be unique per project and a valid hostname as per RFC 1123).
  final pulumi.Input<String?>? name,

  /// Network the server should be attached to on creation. (Can be specified multiple times)
  final pulumi.Input<List<ServerNetwork>?>? networks,

  /// Placement Group ID the server added to on creation.
  final pulumi.Input<int?>? placementGroupId,

  /// (int) The size of the primary disk in GB.
  final pulumi.Input<int?>? primaryDiskSize,

  /// In this block you can either enable / disable ipv4 and ipv6 or link existing primary IPs (checkout the examples).
  /// If this block is not defined, two primary (ipv4 & ipv6) ips getting auto generated.
  final pulumi.Input<List<ServerPublicNet>?>? publicNets,

  /// Enable or disable rebuild protection (Needs to be the same as `deleteProtection`).
  final pulumi.Input<bool?>? rebuildProtection,

  /// Enable and boot in to the specified rescue system. This enables simple installation of custom operating systems. `linux64` or `linux32`
  final pulumi.Input<String?>? rescue,

  /// Name of the server type this server should be created with.
  final pulumi.Input<String?>? serverType,

  /// Whether to try shutting the server down gracefully before deleting it.
  final pulumi.Input<bool?>? shutdownBeforeDeletion,

  /// SSH key IDs or names which should be injected into the server at creation time. Once the server is created, you can not update the list of SSH Keys. If you do change this, you will be prompted to destroy and recreate the server. You can avoid this by setting lifecycle.ignore_changes to `[ sshKeys ]`.
  final pulumi.Input<List<String>?>? sshKeys,

  /// (string) The status of the server.
  final pulumi.Input<String?>? status,

  /// Cloud-Init user data to use during server creation. This field is limited to 32KiB.
  final pulumi.Input<String?>? userData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDeprecatedImages': ?allowDeprecatedImages,
      'backupWindow': ?backupWindow,
      'backups': ?backups,
      'datacenter': ?datacenter,
      'deleteProtection': ?deleteProtection,
      'firewallIds': ?firewallIds,
      'ignoreRemoteFirewallIds': ?ignoreRemoteFirewallIds,
      'image': ?image,
      'ipv4Address': ?ipv4Address,
      'ipv6Address': ?ipv6Address,
      'ipv6Network': ?ipv6Network,
      'iso': ?iso,
      'keepDisk': ?keepDisk,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<ServerNetwork, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'placementGroupId': ?placementGroupId,
      'primaryDiskSize': ?primaryDiskSize,
      'publicNets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerPublicNet>,
            List<Map<String, dynamic>>
          >(
            publicNets,
            (value) =>
                pulumi.Input.encodeList<ServerPublicNet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'rebuildProtection': ?rebuildProtection,
      'rescue': ?rescue,
      'serverType': ?serverType,
      'shutdownBeforeDeletion': ?shutdownBeforeDeletion,
      'sshKeys': ?sshKeys,
      'status': ?status,
      'userData': ?userData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDeprecatedImages: pulumi.decodeOptionalInput(
        map['allowDeprecatedImages'],
        pulumi.decodeBool,
      ),
      backupWindow: pulumi.decodeOptionalInput(
        map['backupWindow'],
        pulumi.decodeString,
      ),
      backups: pulumi.decodeOptionalInput(map['backups'], pulumi.decodeBool),
      datacenter: pulumi.decodeOptionalInput(
        map['datacenter'],
        pulumi.decodeString,
      ),
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      firewallIds: pulumi.decodeOptionalInput(
        map['firewallIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      ignoreRemoteFirewallIds: pulumi.decodeOptionalInput(
        map['ignoreRemoteFirewallIds'],
        pulumi.decodeBool,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      ipv6Network: pulumi.decodeOptionalInput(
        map['ipv6Network'],
        pulumi.decodeString,
      ),
      iso: pulumi.decodeOptionalInput(map['iso'], pulumi.decodeString),
      keepDisk: pulumi.decodeOptionalInput(map['keepDisk'], pulumi.decodeBool),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(value, ServerNetwork.fromMap),
      ),
      placementGroupId: pulumi.decodeOptionalInput(
        map['placementGroupId'],
        pulumi.decodeInt,
      ),
      primaryDiskSize: pulumi.decodeOptionalInput(
        map['primaryDiskSize'],
        pulumi.decodeInt,
      ),
      publicNets: pulumi.decodeOptionalInput(
        map['publicNets'],
        (value) => pulumi.decodeObjectList(value, ServerPublicNet.fromMap),
      ),
      rebuildProtection: pulumi.decodeOptionalInput(
        map['rebuildProtection'],
        pulumi.decodeBool,
      ),
      rescue: pulumi.decodeOptionalInput(map['rescue'], pulumi.decodeString),
      serverType: pulumi.decodeOptionalInput(
        map['serverType'],
        pulumi.decodeString,
      ),
      shutdownBeforeDeletion: pulumi.decodeOptionalInput(
        map['shutdownBeforeDeletion'],
        pulumi.decodeBool,
      ),
      sshKeys: pulumi.decodeOptionalInput(
        map['sshKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
    );
  }
}
