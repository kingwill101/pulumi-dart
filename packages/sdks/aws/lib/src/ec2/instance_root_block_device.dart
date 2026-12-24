// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceRootBlockDevice({
  /// Whether the volume should be destroyed on instance termination. Defaults to `true`.
  final pulumi.Input<bool?>? deleteOnTermination,

  /// Device name, e.g., `/dev/sdh` or `xvdh`.
  final pulumi.Input<String?>? deviceName,

  /// Whether to enable volume encryption. Defaults to `false`. Must be configured to perform drift detection.
  final pulumi.Input<bool?>? encrypted,

  /// Amount of provisioned [IOPS](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-io-characteristics.html). Only valid for volumeType of `io1`, `io2` or `gp3`.
  final pulumi.Input<int?>? iops,

  /// ARN of the KMS Key to use when encrypting the volume. Must be configured to perform drift detection.
  final pulumi.Input<String?>? kmsKeyId,

  /// Map of tags to assign to the device. **Note:** Tags specified here are applied after instance creation via a separate API call. This means they cannot be used with IAM policies that require tags during resource creation (e.g., ABAC policies with `ec2:CreateAction` conditions or SCPs requiring volume tags). For ABAC compliance, use `volumeTags` instead, which applies uniform tags to all volumes during instance creation.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Throughput to provision for a volume in mebibytes per second (MiB/s). This is only valid for `volumeType` of `gp3`.
  final pulumi.Input<int?>? throughput,

  /// ID of the volume. For example, the ID can be accessed like this, `aws_instance.web.root_block_device.0.volume_id`.
  final pulumi.Input<String?>? volumeId,

  /// Size of the volume in gibibytes (GiB).
  final pulumi.Input<int?>? volumeSize,

  /// Type of volume. Valid values include `standard`, `gp2`, `gp3`, `io1`, `io2`, `sc1`, or `st1`. Defaults to the volume type that the AMI uses.
  ///
  /// Modifying the `encrypted` or `kmsKeyId` settings of the `rootBlockDevice` requires resource replacement.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': ?deleteOnTermination,
      'deviceName': ?deviceName,
      'encrypted': ?encrypted,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'throughput': ?throughput,
      'volumeId': ?volumeId,
      'volumeSize': ?volumeSize,
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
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
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
      volumeSize: pulumi.decodeOptionalInput(
        map['volumeSize'],
        pulumi.decodeInt,
      ),
      volumeType: pulumi.decodeOptionalInput(
        map['volumeType'],
        pulumi.decodeString,
      ),
    );
  }
}
