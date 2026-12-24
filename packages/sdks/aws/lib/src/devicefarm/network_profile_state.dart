// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkProfile resources.
class const NetworkProfileState({
  /// ARN of this network profile.
  final pulumi.Input<String?>? arn,

  /// The description of the network profile.
  final pulumi.Input<String?>? description,

  /// The data throughput rate in bits per second, as an integer from `0` to `104857600`. Default value is `104857600`.
  final pulumi.Input<int?>? downlinkBandwidthBits,

  /// Delay time for all packets to destination in milliseconds as an integer from `0` to `2000`.
  final pulumi.Input<int?>? downlinkDelayMs,

  /// Time variation in the delay of received packets in milliseconds as an integer from `0` to `2000`.
  final pulumi.Input<int?>? downlinkJitterMs,

  /// Proportion of received packets that fail to arrive from `0` to `100` percent.
  final pulumi.Input<int?>? downlinkLossPercent,

  /// The name for the network profile.
  final pulumi.Input<String?>? name,

  /// The ARN of the project for the network profile.
  final pulumi.Input<String?>? projectArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The type of network profile to create. Valid values are listed are `PRIVATE` and `CURATED`.
  final pulumi.Input<String?>? type,

  /// The data throughput rate in bits per second, as an integer from `0` to `104857600`. Default value is `104857600`.
  final pulumi.Input<int?>? uplinkBandwidthBits,

  /// Delay time for all packets to destination in milliseconds as an integer from `0` to `2000`.
  final pulumi.Input<int?>? uplinkDelayMs,

  /// Time variation in the delay of received packets in milliseconds as an integer from `0` to `2000`.
  final pulumi.Input<int?>? uplinkJitterMs,

  /// Proportion of received packets that fail to arrive from `0` to `100` percent.
  final pulumi.Input<int?>? uplinkLossPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'downlinkBandwidthBits': ?downlinkBandwidthBits,
      'downlinkDelayMs': ?downlinkDelayMs,
      'downlinkJitterMs': ?downlinkJitterMs,
      'downlinkLossPercent': ?downlinkLossPercent,
      'name': ?name,
      'projectArn': ?projectArn,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'uplinkBandwidthBits': ?uplinkBandwidthBits,
      'uplinkDelayMs': ?uplinkDelayMs,
      'uplinkJitterMs': ?uplinkJitterMs,
      'uplinkLossPercent': ?uplinkLossPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      downlinkBandwidthBits: pulumi.decodeOptionalInput(
        map['downlinkBandwidthBits'],
        pulumi.decodeInt,
      ),
      downlinkDelayMs: pulumi.decodeOptionalInput(
        map['downlinkDelayMs'],
        pulumi.decodeInt,
      ),
      downlinkJitterMs: pulumi.decodeOptionalInput(
        map['downlinkJitterMs'],
        pulumi.decodeInt,
      ),
      downlinkLossPercent: pulumi.decodeOptionalInput(
        map['downlinkLossPercent'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectArn: pulumi.decodeOptionalInput(
        map['projectArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      uplinkBandwidthBits: pulumi.decodeOptionalInput(
        map['uplinkBandwidthBits'],
        pulumi.decodeInt,
      ),
      uplinkDelayMs: pulumi.decodeOptionalInput(
        map['uplinkDelayMs'],
        pulumi.decodeInt,
      ),
      uplinkJitterMs: pulumi.decodeOptionalInput(
        map['uplinkJitterMs'],
        pulumi.decodeInt,
      ),
      uplinkLossPercent: pulumi.decodeOptionalInput(
        map['uplinkLossPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
