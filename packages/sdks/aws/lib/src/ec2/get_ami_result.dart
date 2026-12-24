// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ami_block_device_mapping.dart';
import 'get_ami_filter.dart';
import 'get_ami_product_code.dart';

/// Result data returned by getAmi.
class const GetAmiResult({
  final bool? allowUnsafeFilter,

  /// OS architecture of the AMI (ie: `i386` or `x8664`).
  final String? architecture,

  /// ARN of the AMI.
  final String? arn,

  /// Set of objects with block device mappings of the AMI. See `blockDeviceMappings` below.
  final List<GetAmiBlockDeviceMapping>? blockDeviceMappings,

  /// Boot mode of the image.
  final String? bootMode,

  /// Date and time the image was created.
  final String? creationDate,

  /// Date and time when the image will be deprecated.
  final String? deprecationTime,

  /// Description of the AMI that was provided during image creation.
  final String? description,

  /// Whether enhanced networking with ENA is enabled.
  final bool? enaSupport,
  final List<String>? executableUsers,
  final List<GetAmiFilter>? filters,

  /// Hypervisor type of the image.
  final String? hypervisor,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ID of the AMI. Should be the same as the resource `id`.
  final String? imageId,

  /// Location of the AMI.
  final String? imageLocation,

  /// AWS account alias (for example, `amazon`, `self`) or the AWS account ID of the AMI owner.
  final String? imageOwnerAlias,

  /// Type of image.
  final String? imageType,

  /// Instance Metadata Service (IMDS) support mode for the image. Set to `v2.0` if instances ran from this image enforce IMDSv2.
  final String? imdsSupport,
  final bool? includeDeprecated,

  /// Kernel associated with the image, if any. Only applicable for machine images.
  final String? kernelId,

  /// Date and time, in ISO 8601 date-time format, when the AMI was last used to launch an EC2 instance. When the AMI is used to launch an instance, there is a 24-hour delay before that usage is reported. For more information, see the following [AWS document](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-last-launched-time.html).
  final String? lastLaunchedTime,
  final bool? mostRecent,

  /// Name of the filter. For a full reference, check out [describe-images in the AWS CLI reference](http://docs.aws.amazon.com/cli/latest/reference/ec2/describe-images.html).
  final String? name,
  final String? nameRegex,

  /// AWS account ID of the image owner.
  final String? ownerId,
  final List<String>? owners,

  /// Value is Windows for `Windows` AMIs; otherwise blank.
  final String? platform,

  /// Platform details associated with the billing code of the AMI.
  final String? platformDetails,

  /// Any product codes associated with the AMI. See `productCodes` below.
  final List<GetAmiProductCode>? productCodes,

  /// `true` if the image has public launch permissions.
  final bool? public,

  /// RAM disk associated with the image, if any. Only applicable for machine images.
  final String? ramdiskId,
  final String? region,

  /// Device name of the root device.
  final String? rootDeviceName,

  /// Type of root device (ie: `ebs` or `instance-store`).
  final String? rootDeviceType,

  /// Snapshot ID associated with the root device, if any (only applies to `ebs` root devices).
  final String? rootSnapshotId,

  /// Whether enhanced networking is enabled.
  final String? sriovNetSupport,

  /// Current state of the AMI. If the state is `available`, the image is successfully registered and can be used to launch an instance.
  final String? state,

  /// Describes a state change. Fields are `UNSET` if not available. See `stateReason` below.
  final Map<String, String>? stateReason,

  /// Any tags assigned to the image.
  final Map<String, String>? tags,

  /// If the image is configured for NitroTPM support, the value is `v2.0`.
  final String? tpmSupport,
  final String? uefiData,

  /// Operation of the Amazon EC2 instance and the billing code that is associated with the AMI.
  final String? usageOperation,

  /// Type of virtualization of the AMI (ie: `hvm` or `paravirtual`).
  final String? virtualizationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowUnsafeFilter': ?allowUnsafeFilter,
      'architecture': ?architecture,
      'arn': ?arn,
      'blockDeviceMappings': ?switch (blockDeviceMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAmiBlockDeviceMapping,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'bootMode': ?bootMode,
      'creationDate': ?creationDate,
      'deprecationTime': ?deprecationTime,
      'description': ?description,
      'enaSupport': ?enaSupport,
      'executableUsers': ?executableUsers,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAmiFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'hypervisor': ?hypervisor,
      'id': ?id,
      'imageId': ?imageId,
      'imageLocation': ?imageLocation,
      'imageOwnerAlias': ?imageOwnerAlias,
      'imageType': ?imageType,
      'imdsSupport': ?imdsSupport,
      'includeDeprecated': ?includeDeprecated,
      'kernelId': ?kernelId,
      'lastLaunchedTime': ?lastLaunchedTime,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'nameRegex': ?nameRegex,
      'ownerId': ?ownerId,
      'owners': ?owners,
      'platform': ?platform,
      'platformDetails': ?platformDetails,
      'productCodes': ?switch (productCodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAmiProductCode, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'public': ?public,
      'ramdiskId': ?ramdiskId,
      'region': ?region,
      'rootDeviceName': ?rootDeviceName,
      'rootDeviceType': ?rootDeviceType,
      'rootSnapshotId': ?rootSnapshotId,
      'sriovNetSupport': ?sriovNetSupport,
      'state': ?state,
      'stateReason': ?stateReason,
      'tags': ?tags,
      'tpmSupport': ?tpmSupport,
      'uefiData': ?uefiData,
      'usageOperation': ?usageOperation,
      'virtualizationType': ?virtualizationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowUnsafeFilter: pulumi.decodeOptional(
        map['allowUnsafeFilter'],
        pulumi.decodeBool,
      ),
      architecture: pulumi.decodeOptional(
        map['architecture'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      blockDeviceMappings: pulumi.decodeOptional(
        map['blockDeviceMappings'],
        (value) =>
            pulumi.decodeObjectList(value, GetAmiBlockDeviceMapping.fromMap),
      ),
      bootMode: pulumi.decodeOptional(map['bootMode'], pulumi.decodeString),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      deprecationTime: pulumi.decodeOptional(
        map['deprecationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enaSupport: pulumi.decodeOptional(map['enaSupport'], pulumi.decodeBool),
      executableUsers: pulumi.decodeOptional(
        map['executableUsers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetAmiFilter.fromMap),
      ),
      hypervisor: pulumi.decodeOptional(map['hypervisor'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageId: pulumi.decodeOptional(map['imageId'], pulumi.decodeString),
      imageLocation: pulumi.decodeOptional(
        map['imageLocation'],
        pulumi.decodeString,
      ),
      imageOwnerAlias: pulumi.decodeOptional(
        map['imageOwnerAlias'],
        pulumi.decodeString,
      ),
      imageType: pulumi.decodeOptional(map['imageType'], pulumi.decodeString),
      imdsSupport: pulumi.decodeOptional(
        map['imdsSupport'],
        pulumi.decodeString,
      ),
      includeDeprecated: pulumi.decodeOptional(
        map['includeDeprecated'],
        pulumi.decodeBool,
      ),
      kernelId: pulumi.decodeOptional(map['kernelId'], pulumi.decodeString),
      lastLaunchedTime: pulumi.decodeOptional(
        map['lastLaunchedTime'],
        pulumi.decodeString,
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      owners: pulumi.decodeOptional(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      platform: pulumi.decodeOptional(map['platform'], pulumi.decodeString),
      platformDetails: pulumi.decodeOptional(
        map['platformDetails'],
        pulumi.decodeString,
      ),
      productCodes: pulumi.decodeOptional(
        map['productCodes'],
        (value) => pulumi.decodeObjectList(value, GetAmiProductCode.fromMap),
      ),
      public: pulumi.decodeOptional(map['public'], pulumi.decodeBool),
      ramdiskId: pulumi.decodeOptional(map['ramdiskId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootDeviceName: pulumi.decodeOptional(
        map['rootDeviceName'],
        pulumi.decodeString,
      ),
      rootDeviceType: pulumi.decodeOptional(
        map['rootDeviceType'],
        pulumi.decodeString,
      ),
      rootSnapshotId: pulumi.decodeOptional(
        map['rootSnapshotId'],
        pulumi.decodeString,
      ),
      sriovNetSupport: pulumi.decodeOptional(
        map['sriovNetSupport'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tpmSupport: pulumi.decodeOptional(map['tpmSupport'], pulumi.decodeString),
      uefiData: pulumi.decodeOptional(map['uefiData'], pulumi.decodeString),
      usageOperation: pulumi.decodeOptional(
        map['usageOperation'],
        pulumi.decodeString,
      ),
      virtualizationType: pulumi.decodeOptional(
        map['virtualizationType'],
        pulumi.decodeString,
      ),
    );
  }
}
