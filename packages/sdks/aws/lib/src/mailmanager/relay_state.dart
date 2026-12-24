// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'relay_authentication.dart';

/// Input properties used for looking up and filtering Relay resources.
class const RelayState({
  /// ARN of the relay.
  final pulumi.Input<String?>? arn,

  /// Authentication configuration for the relay. See `authentication` Block.
  final pulumi.Input<RelayAuthentication?>? authentication,

  /// Timestamp when the relay was created.
  final pulumi.Input<String?>? createdTimestamp,

  /// Timestamp when the relay was last modified.
  final pulumi.Input<String?>? lastModifiedTimestamp,

  /// Name of the relay.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Hostname of the SMTP server.
  final pulumi.Input<String?>? serverName,

  /// Port of the SMTP server.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? serverPort,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            RelayAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'createdTimestamp': ?createdTimestamp,
      'lastModifiedTimestamp': ?lastModifiedTimestamp,
      'name': ?name,
      'region': ?region,
      'serverName': ?serverName,
      'serverPort': ?serverPort,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        RelayAuthentication.fromMap,
      ),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      lastModifiedTimestamp: pulumi.decodeOptionalInput(
        map['lastModifiedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      serverPort: pulumi.decodeOptionalInput(
        map['serverPort'],
        pulumi.decodeInt,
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
