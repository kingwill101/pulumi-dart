// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_copy_timeouts.dart';

/// Input properties used for looking up and filtering VolumeCopy resources.
class const VolumeCopyState({
  /// ARN of the copied EBS volume.
  final pulumi.Input<String?>? arn,

  /// Availability Zone for the copied volume.
  final pulumi.Input<String?>? availabilityZone,

  /// Provisioned IOPS for the copied volume. Use only with volume types that support provisioned IOPS, such as `gp3`.
  final pulumi.Input<int?>? iops,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration. This must match the Region of the source EBS volume referenced by `sourceVolumeId`.
  final pulumi.Input<String?>? region,

  /// Size of the copied volume, in GiB.
  final pulumi.Input<int?>? size,

  /// ID of the source EBS volume to copy. Changing this value forces replacement of the resource.
  final pulumi.Input<String?>? sourceVolumeId,

  /// A map of tags to assign to the copied volume. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Throughput for the copied volume, in MiB/s. Valid only when `volumeType` is `gp3`.
  final pulumi.Input<int?>? throughput,
  final pulumi.Input<VolumeCopyTimeouts?>? timeouts,

  /// Type of the copied EBS volume. Valid values include `gp2`, `gp3`, `io1`, `io2`, `sc1`, `st1`, and `standard`.
  ///
  /// &gt; **NOTE:** When changing the `size`, `iops` or `type` of a volume, there are [considerations](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volume-types.html) to be aware of.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'iops': ?iops,
      'region': ?region,
      'size': ?size,
      'sourceVolumeId': ?sourceVolumeId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'throughput': ?throughput,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeCopyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      sourceVolumeId: pulumi.decodeOptionalInput(
        map['sourceVolumeId'],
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
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VolumeCopyTimeouts.fromMap,
      ),
      volumeType: pulumi.decodeOptionalInput(
        map['volumeType'],
        pulumi.decodeString,
      ),
    );
  }
}
