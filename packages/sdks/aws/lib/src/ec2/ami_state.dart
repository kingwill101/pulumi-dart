// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ami_ebs_block_device.dart';
import 'ami_ephemeral_block_device.dart';

/// Input properties used for looking up and filtering Ami resources.
class const AmiState({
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
  final pulumi.Input<List<AmiEbsBlockDevice>?>? ebsBlockDevices,

  /// Whether enhanced networking with ENA is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? enaSupport,

  /// Nested block describing an ephemeral block device that
  /// should be attached to created instances. The structure of this block is described below.
  final pulumi.Input<List<AmiEphemeralBlockDevice>?>? ephemeralBlockDevices,

  /// Hypervisor type of the image.
  final pulumi.Input<String?>? hypervisor,
  final pulumi.Input<String?>? imageLocation,

  /// AWS account alias (for example, amazon, self) or the AWS account ID of the AMI owner.
  final pulumi.Input<String?>? imageOwnerAlias,

  /// Type of image.
  final pulumi.Input<String?>? imageType,

  /// If EC2 instances started from this image should require the use of the Instance Metadata Service V2 (IMDSv2), set this argument to `v2.0`. For more information, see [Configure instance metadata options for new instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-IMDS-new-instances.html#configure-IMDS-new-instances-ami-configuration).
  final pulumi.Input<String?>? imdsSupport,
  final pulumi.Input<String?>? kernelId,

  /// Date and time, in ISO 8601 date-time format , when the AMI was last used to launch an EC2 instance. When the AMI is used to launch an instance, there is a 24-hour delay before that usage is reported. For more information, see the following [AWS document](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-last-launched-time.html).
  final pulumi.Input<String?>? lastLaunchedTime,
  final pulumi.Input<bool?>? manageEbsSnapshots,

  /// Region-unique name for the AMI.
  final pulumi.Input<String?>? name,

  /// AWS account ID of the image owner.
  final pulumi.Input<String?>? ownerId,

  /// This value is set to windows for Windows AMIs; otherwise, it is blank.
  final pulumi.Input<String?>? platform,

  /// Platform details associated with the billing code of the AMI.
  final pulumi.Input<String?>? platformDetails,

  /// Whether the image has public launch permissions.
  final pulumi.Input<bool?>? public,
  final pulumi.Input<String?>? ramdiskId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the root device (for example, `/dev/sda1`, or `/dev/xvda`).
  final pulumi.Input<String?>? rootDeviceName,

  /// Snapshot ID for the root volume (for EBS-backed AMIs)
  final pulumi.Input<String?>? rootSnapshotId,
  final pulumi.Input<String?>? sriovNetSupport,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// If the image is configured for NitroTPM support, the value is `v2.0`. For more information, see [NitroTPM](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitrotpm.html) in the EC2 User Guide.
  final pulumi.Input<String?>? tpmSupport,

  /// Base64 representation of the non-volatile UEFI variable store.
  final pulumi.Input<String?>? uefiData,

  /// Operation of the Amazon EC2 instance and the billing code that is associated with the AMI.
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
            List<AmiEbsBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ebsBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  AmiEbsBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enaSupport': ?enaSupport,
      'ephemeralBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<AmiEphemeralBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ephemeralBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  AmiEphemeralBlockDevice,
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
        (value) => pulumi.decodeObjectList(value, AmiEbsBlockDevice.fromMap),
      ),
      enaSupport: pulumi.decodeOptionalInput(
        map['enaSupport'],
        pulumi.decodeBool,
      ),
      ephemeralBlockDevices: pulumi.decodeOptionalInput(
        map['ephemeralBlockDevices'],
        (value) =>
            pulumi.decodeObjectList(value, AmiEphemeralBlockDevice.fromMap),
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
