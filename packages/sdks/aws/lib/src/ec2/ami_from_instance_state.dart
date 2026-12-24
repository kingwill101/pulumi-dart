// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ami_from_instance_ebs_block_device.dart';
import 'ami_from_instance_ephemeral_block_device.dart';

/// Input properties used for looking up and filtering AmiFromInstance resources.
class const AmiFromInstanceState({
  /// Machine architecture for created instances. Defaults to `x8664`.
  final pulumi.Input<String?>? architecture,

  /// ARN of the AMI.
  final pulumi.Input<String?>? arn,

  /// Boot mode of the AMI. For more information, see [Boot modes](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-boot.html) in the EC2 User Guide.
  final pulumi.Input<String?>? bootMode,

  /// Date and time to deprecate the AMI. If you specified a value for seconds, Amazon EC2 rounds the seconds to the nearest minute. Valid values: [RFC3339 time string](https://tools.ietf.org/html/rfc3339#section-5.8) (`YYYY-MM-DDTHH:MM:SSZ`)
  final pulumi.Input<String?>? deprecationTime,

  /// Longer, human-readable description for the AMI.
  final pulumi.Input<String?>? description,

  /// Nested block describing an EBS block device that should be
  /// attached to created instances. The structure of this block is described below.
  final pulumi.Input<List<AmiFromInstanceEbsBlockDevice>?>? ebsBlockDevices,

  /// Whether enhanced networking with ENA is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? enaSupport,

  /// Nested block describing an ephemeral block device that
  /// should be attached to created instances. The structure of this block is described below.
  final pulumi.Input<List<AmiFromInstanceEphemeralBlockDevice>?>?
  ephemeralBlockDevices,
  final pulumi.Input<String?>? hypervisor,

  /// Path to an S3 object containing an image manifest, e.g., created
  /// by the `ec2-upload-bundle` command in the EC2 command line tools.
  final pulumi.Input<String?>? imageLocation,
  final pulumi.Input<String?>? imageOwnerAlias,
  final pulumi.Input<String?>? imageType,

  /// If EC2 instances started from this image should require the use of the Instance Metadata Service V2 (IMDSv2), set this argument to `v2.0`. For more information, see [Configure instance metadata options for new instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-IMDS-new-instances.html#configure-IMDS-new-instances-ami-configuration).
  final pulumi.Input<String?>? imdsSupport,

  /// ID of the kernel image (AKI) that will be used as the paravirtual
  /// kernel in created instances.
  final pulumi.Input<String?>? kernelId,
  final pulumi.Input<String?>? lastLaunchedTime,
  final pulumi.Input<bool?>? manageEbsSnapshots,

  /// Region-unique name for the AMI.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? ownerId,
  final pulumi.Input<String?>? platform,
  final pulumi.Input<String?>? platformDetails,
  final pulumi.Input<bool?>? public,

  /// ID of an initrd image (ARI) that will be used when booting the
  /// created instances.
  final pulumi.Input<String?>? ramdiskId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the root device (for example, `/dev/sda1`, or `/dev/xvda`).
  final pulumi.Input<String?>? rootDeviceName,
  final pulumi.Input<String?>? rootSnapshotId,

  /// Boolean that overrides the behavior of stopping
  /// the instance before snapshotting. This is risky since it may cause a snapshot of an
  /// inconsistent filesystem state, but can be used to avoid downtime if the user otherwise
  /// guarantees that no filesystem writes will be underway at the time of snapshot.
  final pulumi.Input<bool?>? snapshotWithoutReboot,

  /// ID of the instance to use as the basis of the AMI.
  final pulumi.Input<String?>? sourceInstanceId,

  /// When set to "simple" (the default), enables enhanced networking
  /// for created instances. No other value is supported at this time.
  final pulumi.Input<String?>? sriovNetSupport,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// If the image is configured for NitroTPM support, the value is `v2.0`. For more information, see [NitroTPM](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitrotpm.html) in the EC2 User Guide.
  final pulumi.Input<String?>? tpmSupport,

  /// Base64 representation of the non-volatile UEFI variable store.
  final pulumi.Input<String?>? uefiData,
  final pulumi.Input<String?>? usageOperation,

  /// Keyword to choose what virtualization mode created instances
  /// will use. Can be either "paravirtual" (the default) or "hvm". The choice of virtualization type
  /// changes the set of further arguments that are required, as described below.
  final pulumi.Input<String?>? virtualizationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': ?architecture,
      'arn': ?arn,
      'bootMode': ?bootMode,
      'deprecationTime': ?deprecationTime,
      'description': ?description,
      'ebsBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<AmiFromInstanceEbsBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ebsBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  AmiFromInstanceEbsBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enaSupport': ?enaSupport,
      'ephemeralBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<AmiFromInstanceEphemeralBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ephemeralBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  AmiFromInstanceEphemeralBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hypervisor': ?hypervisor,
      'imageLocation': ?imageLocation,
      'imageOwnerAlias': ?imageOwnerAlias,
      'imageType': ?imageType,
      'imdsSupport': ?imdsSupport,
      'kernelId': ?kernelId,
      'lastLaunchedTime': ?lastLaunchedTime,
      'manageEbsSnapshots': ?manageEbsSnapshots,
      'name': ?name,
      'ownerId': ?ownerId,
      'platform': ?platform,
      'platformDetails': ?platformDetails,
      'public': ?public,
      'ramdiskId': ?ramdiskId,
      'region': ?region,
      'rootDeviceName': ?rootDeviceName,
      'rootSnapshotId': ?rootSnapshotId,
      'snapshotWithoutReboot': ?snapshotWithoutReboot,
      'sourceInstanceId': ?sourceInstanceId,
      'sriovNetSupport': ?sriovNetSupport,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tpmSupport': ?tpmSupport,
      'uefiData': ?uefiData,
      'usageOperation': ?usageOperation,
      'virtualizationType': ?virtualizationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bootMode: pulumi.decodeOptionalInput(
        map['bootMode'],
        pulumi.decodeString,
      ),
      deprecationTime: pulumi.decodeOptionalInput(
        map['deprecationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ebsBlockDevices: pulumi.decodeOptionalInput(
        map['ebsBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          AmiFromInstanceEbsBlockDevice.fromMap,
        ),
      ),
      enaSupport: pulumi.decodeOptionalInput(
        map['enaSupport'],
        pulumi.decodeBool,
      ),
      ephemeralBlockDevices: pulumi.decodeOptionalInput(
        map['ephemeralBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          AmiFromInstanceEphemeralBlockDevice.fromMap,
        ),
      ),
      hypervisor: pulumi.decodeOptionalInput(
        map['hypervisor'],
        pulumi.decodeString,
      ),
      imageLocation: pulumi.decodeOptionalInput(
        map['imageLocation'],
        pulumi.decodeString,
      ),
      imageOwnerAlias: pulumi.decodeOptionalInput(
        map['imageOwnerAlias'],
        pulumi.decodeString,
      ),
      imageType: pulumi.decodeOptionalInput(
        map['imageType'],
        pulumi.decodeString,
      ),
      imdsSupport: pulumi.decodeOptionalInput(
        map['imdsSupport'],
        pulumi.decodeString,
      ),
      kernelId: pulumi.decodeOptionalInput(
        map['kernelId'],
        pulumi.decodeString,
      ),
      lastLaunchedTime: pulumi.decodeOptionalInput(
        map['lastLaunchedTime'],
        pulumi.decodeString,
      ),
      manageEbsSnapshots: pulumi.decodeOptionalInput(
        map['manageEbsSnapshots'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      platformDetails: pulumi.decodeOptionalInput(
        map['platformDetails'],
        pulumi.decodeString,
      ),
      public: pulumi.decodeOptionalInput(map['public'], pulumi.decodeBool),
      ramdiskId: pulumi.decodeOptionalInput(
        map['ramdiskId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootDeviceName: pulumi.decodeOptionalInput(
        map['rootDeviceName'],
        pulumi.decodeString,
      ),
      rootSnapshotId: pulumi.decodeOptionalInput(
        map['rootSnapshotId'],
        pulumi.decodeString,
      ),
      snapshotWithoutReboot: pulumi.decodeOptionalInput(
        map['snapshotWithoutReboot'],
        pulumi.decodeBool,
      ),
      sourceInstanceId: pulumi.decodeOptionalInput(
        map['sourceInstanceId'],
        pulumi.decodeString,
      ),
      sriovNetSupport: pulumi.decodeOptionalInput(
        map['sriovNetSupport'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tpmSupport: pulumi.decodeOptionalInput(
        map['tpmSupport'],
        pulumi.decodeString,
      ),
      uefiData: pulumi.decodeOptionalInput(
        map['uefiData'],
        pulumi.decodeString,
      ),
      usageOperation: pulumi.decodeOptionalInput(
        map['usageOperation'],
        pulumi.decodeString,
      ),
      virtualizationType: pulumi.decodeOptionalInput(
        map['virtualizationType'],
        pulumi.decodeString,
      ),
    );
  }
}
