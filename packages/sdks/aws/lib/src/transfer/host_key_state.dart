// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HostKey resources.
class const HostKeyState({
  /// ARN of host key.
  final pulumi.Input<String?>? arn,

  /// Text description.
  final pulumi.Input<String?>? description,

  /// Private key portion of an SSH key pair.
  final pulumi.Input<String?>? hostKeyBody,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Write-only private key portion of an SSH key pair, guaranteed not to be written to plan or state artifacts. One of `hostKeyBody` or `hostKeyBodyWo` must be configured.
  final pulumi.Input<String?>? hostKeyBodyWo,

  /// Public key fingerprint.
  final pulumi.Input<String?>? hostKeyFingerprint,

  /// ID of the host key.
  final pulumi.Input<String?>? hostKeyId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Server ID.
  final pulumi.Input<String?>? serverId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'hostKeyBody': ?hostKeyBody,
      'hostKeyBodyWo': ?hostKeyBodyWo,
      'hostKeyFingerprint': ?hostKeyFingerprint,
      'hostKeyId': ?hostKeyId,
      'region': ?region,
      'serverId': ?serverId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hostKeyBody: pulumi.decodeOptionalInput(
        map['hostKeyBody'],
        pulumi.decodeString,
      ),
      hostKeyBodyWo: pulumi.decodeOptionalInput(
        map['hostKeyBodyWo'],
        pulumi.decodeString,
      ),
      hostKeyFingerprint: pulumi.decodeOptionalInput(
        map['hostKeyFingerprint'],
        pulumi.decodeString,
      ),
      hostKeyId: pulumi.decodeOptionalInput(
        map['hostKeyId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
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
    );
  }
}
