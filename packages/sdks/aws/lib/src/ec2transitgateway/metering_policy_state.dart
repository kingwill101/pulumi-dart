// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metering_policy_timeouts.dart';

/// Input properties used for looking up and filtering MeteringPolicy resources.
class const MeteringPolicyState({
  /// EC2 Transit Gateway Metering Policy ARN.
  final pulumi.Input<String?>? arn,

  /// Set of Transit Gateway attachment IDs to designate as middlebox attachments for this metering policy.
  final pulumi.Input<List<String>?>? middleboxAttachmentIds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the EC2 Transit Gateway Metering Policy. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<MeteringPolicyTimeouts?>? timeouts,

  /// EC2 Transit Gateway identifier.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? transitGatewayId,

  /// EC2 Transit Gateway Metering Policy identifier.
  final pulumi.Input<String?>? transitGatewayMeteringPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'middleboxAttachmentIds': ?middleboxAttachmentIds,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MeteringPolicyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transitGatewayId': ?transitGatewayId,
      'transitGatewayMeteringPolicyId': ?transitGatewayMeteringPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      middleboxAttachmentIds: pulumi.decodeOptionalInput(
        map['middleboxAttachmentIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MeteringPolicyTimeouts.fromMap,
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transitGatewayMeteringPolicyId: pulumi.decodeOptionalInput(
        map['transitGatewayMeteringPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
