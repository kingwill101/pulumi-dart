// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'droplet_backup_policy.dart';

/// Input properties used for looking up and filtering Droplet resources.
class const DropletState({
  /// An object specifying the backup policy for the Droplet. If omitted and `backups` is `true`, the backup plan will default to daily.
  final pulumi.Input<DropletBackupPolicy?>? backupPolicy,

  /// Boolean controlling if backups are made. Defaults to
  /// false.
  final pulumi.Input<bool?>? backups,
  final pulumi.Input<String?>? createdAt,

  /// The size of the instance's disk in GB
  final pulumi.Input<int?>? disk,

  /// A boolean indicating whether to install the
  /// DigitalOcean agent used for providing access to the Droplet web console in
  /// the control panel. By default, the agent is installed on new Droplets but
  /// installation errors (i.e. OS not supported) are ignored. To prevent it from
  /// being installed, set to `false`. To make installation errors fatal, explicitly
  /// set it to `true`.
  final pulumi.Input<bool?>? dropletAgent,

  /// The uniform resource name of the Droplet
  final pulumi.Input<String?>? dropletUrn,

  /// The partition mode for a GPU Droplet. Omit to
  /// create a full GPU (equivalent to `PARTITION_MODE_SPX_NPS1`). Valid values are
  /// `PARTITION_MODE_SPX_NPS1` and `PARTITION_MODE_DPX_NPS2`. Only supported on GPU
  /// sizes that advertise the mode in their `supportedPartitionModes` (see the
  /// `digitalocean.getSizes` data source). Changing this forces a new resource to be
  /// created.
  ///
  /// &gt; **NOTE:** If you use `volumeIds` on a Droplet, Terraform will assume management over the full set volumes for the instance, and treat additional volumes as a drift. For this reason, `volumeIds` must not be mixed with external `digitalocean.VolumeAttachment` resources for a given instance.
  ///
  /// &gt; **NOTE:** Read-back of `gpuPartitionMode` on an existing Droplet is not yet available from the DigitalOcean API. The value is only returned when the Droplet is created, so this provider preserves the configured value rather than refreshing it.
  final pulumi.Input<String?>? gpuPartitionMode,

  /// A boolean indicating whether the droplet
  /// should be gracefully shut down before it is deleted.
  final pulumi.Input<bool?>? gracefulShutdown,

  /// The Droplet image ID or slug. This could be either image ID or droplet snapshot ID. You can find image IDs and slugs using the [DigitalOcean API](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Images).
  final pulumi.Input<String?>? image,

  /// The IPv4 address
  final pulumi.Input<String?>? ipv4Address,

  /// The private networking IPv4 address
  final pulumi.Input<String?>? ipv4AddressPrivate,

  /// Boolean controlling if IPv6 is enabled. Defaults to false.
  /// Once enabled for a Droplet, IPv6 can not be disabled. When enabling IPv6 on
  /// an existing Droplet, [additional OS-level configuration](https://docs.digitalocean.com/products/networking/ipv6/how-to/enable/#on-existing-droplets)
  /// is required.
  final pulumi.Input<bool?>? ipv6,

  /// The IPv6 address
  final pulumi.Input<String?>? ipv6Address,

  /// Is the Droplet locked
  final pulumi.Input<bool?>? locked,
  final pulumi.Input<int?>? memory,

  /// Boolean controlling whether monitoring agent is installed.
  /// Defaults to false. If set to `true`, you can configure monitor alert policies
  /// [monitor alert resource](https://www.terraform.io/providers/digitalocean/digitalocean/latest/docs/resources/monitor_alert)
  final pulumi.Input<bool?>? monitoring,

  /// The Droplet name.
  final pulumi.Input<String?>? name,

  /// Droplet hourly price
  final pulumi.Input<double?>? priceHourly,

  /// Droplet monthly price
  final pulumi.Input<double?>? priceMonthly,

  /// **Deprecated** Boolean controlling if private networking
  /// is enabled. This parameter has been deprecated. Use `vpcUuid` instead to specify a VPC network for the Droplet. If no `vpcUuid` is provided, the Droplet will be placed in your account's default VPC for the region.
  final pulumi.Input<bool?>? privateNetworking,

  /// A boolean indicating whether to enables public networking for the Droplet or not.
  /// By default, this is always enabled on new droplets.
  /// But, by explicitly setting it to false, you can create a droplet with public networking entirely disabled.
  final pulumi.Input<bool?>? publicNetworking,

  /// The region where the Droplet will be created.
  final pulumi.Input<dynamic>? region,

  /// Boolean controlling whether to increase the disk
  /// size when resizing a Droplet. It defaults to `true`. When set to `false`,
  /// only the Droplet's RAM and CPU will be resized. **Increasing a Droplet's disk
  /// size is a permanent change**. Increasing only RAM and CPU is reversible.
  final pulumi.Input<bool?>? resizeDisk,

  /// The unique slug that identifies the type of Droplet. You may list the available slugs using the [DigitalOcean API](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Sizes).
  final pulumi.Input<dynamic>? size,

  /// A list of SSH key IDs or fingerprints to enable in
  /// the format `[12345, 123456]`. To retrieve this info, use the
  /// [DigitalOcean API](https://docs.digitalocean.com/reference/api/digitalocean/#tag/SSH-Keys)
  /// or CLI (`doctl compute ssh-key list`). Once a Droplet is created keys can not
  /// be added or removed via this provider. Modifying this field will prompt you
  /// to destroy and recreate the Droplet.
  final pulumi.Input<List<String>?>? sshKeys,

  /// The status of the Droplet
  final pulumi.Input<String?>? status,

  /// A list of the tags to be applied to this Droplet.
  final pulumi.Input<List<String>?>? tags,

  /// A string of the desired User Data provided [during Droplet creation](https://docs.digitalocean.com/products/droplets/how-to/provide-user-data/). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userData,

  /// The number of the instance's virtual CPUs
  final pulumi.Input<int?>? vcpus,

  /// A list of the IDs of each [block storage volume](https://www.terraform.io/providers/digitalocean/digitalocean/latest/docs/resources/volume) to be attached to the Droplet.
  final pulumi.Input<List<String>?>? volumeIds,

  /// The ID of the VPC where the Droplet will be located.
  final pulumi.Input<String?>? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DropletBackupPolicy,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'backups': ?backups,
      'createdAt': ?createdAt,
      'disk': ?disk,
      'dropletAgent': ?dropletAgent,
      'dropletUrn': ?dropletUrn,
      'gpuPartitionMode': ?gpuPartitionMode,
      'gracefulShutdown': ?gracefulShutdown,
      'image': ?image,
      'ipv4Address': ?ipv4Address,
      'ipv4AddressPrivate': ?ipv4AddressPrivate,
      'ipv6': ?ipv6,
      'ipv6Address': ?ipv6Address,
      'locked': ?locked,
      'memory': ?memory,
      'monitoring': ?monitoring,
      'name': ?name,
      'priceHourly': ?priceHourly,
      'priceMonthly': ?priceMonthly,
      'privateNetworking': ?privateNetworking,
      'publicNetworking': ?publicNetworking,
      'region': ?region,
      'resizeDisk': ?resizeDisk,
      'size': ?size,
      'sshKeys': ?sshKeys,
      'status': ?status,
      'tags': ?tags,
      'userData': ?userData,
      'vcpus': ?vcpus,
      'volumeIds': ?volumeIds,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicy: pulumi.decodeOptionalObjectInput(
        map['backupPolicy'],
        DropletBackupPolicy.fromMap,
      ),
      backups: pulumi.decodeOptionalInput(map['backups'], pulumi.decodeBool),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      disk: pulumi.decodeOptionalInput(map['disk'], pulumi.decodeInt),
      dropletAgent: pulumi.decodeOptionalInput(
        map['dropletAgent'],
        pulumi.decodeBool,
      ),
      dropletUrn: pulumi.decodeOptionalInput(
        map['dropletUrn'],
        pulumi.decodeString,
      ),
      gpuPartitionMode: pulumi.decodeOptionalInput(
        map['gpuPartitionMode'],
        pulumi.decodeString,
      ),
      gracefulShutdown: pulumi.decodeOptionalInput(
        map['gracefulShutdown'],
        pulumi.decodeBool,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv4AddressPrivate: pulumi.decodeOptionalInput(
        map['ipv4AddressPrivate'],
        pulumi.decodeString,
      ),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeBool),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      monitoring: pulumi.decodeOptionalInput(
        map['monitoring'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priceHourly: pulumi.decodeOptionalInput(
        map['priceHourly'],
        pulumi.decodeNumber,
      ),
      priceMonthly: pulumi.decodeOptionalInput(
        map['priceMonthly'],
        pulumi.decodeNumber,
      ),
      privateNetworking: pulumi.decodeOptionalInput(
        map['privateNetworking'],
        pulumi.decodeBool,
      ),
      publicNetworking: pulumi.decodeOptionalInput(
        map['publicNetworking'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], (value) => value),
      resizeDisk: pulumi.decodeOptionalInput(
        map['resizeDisk'],
        pulumi.decodeBool,
      ),
      size: pulumi.decodeOptionalInput(map['size'], (value) => value),
      sshKeys: pulumi.decodeOptionalInput(
        map['sshKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      vcpus: pulumi.decodeOptionalInput(map['vcpus'], pulumi.decodeInt),
      volumeIds: pulumi.decodeOptionalInput(
        map['volumeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
