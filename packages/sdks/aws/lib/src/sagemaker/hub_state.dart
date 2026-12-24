// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_s3_storage_config.dart';

/// Input properties used for looking up and filtering Hub resources.
class const HubState({
  /// ARN assigned by AWS to this Hub.
  final pulumi.Input<String?>? arn,

  /// A description of the hub.
  final pulumi.Input<String?>? hubDescription,

  /// The display name of the hub.
  final pulumi.Input<String?>? hubDisplayName,

  /// The name of the hub.
  final pulumi.Input<String?>? hubName,

  /// The searchable keywords for the hub.
  final pulumi.Input<List<String>?>? hubSearchKeywords,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The Amazon S3 storage configuration for the hub. See S3 Storage Config details below.
  final pulumi.Input<HubS3StorageConfig?>? s3StorageConfig,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'hubDescription': ?hubDescription,
      'hubDisplayName': ?hubDisplayName,
      'hubName': ?hubName,
      'hubSearchKeywords': ?hubSearchKeywords,
      'region': ?region,
      's3StorageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HubS3StorageConfig,
            Map<String, dynamic>
          >(s3StorageConfig, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      hubDescription: pulumi.decodeOptionalInput(
        map['hubDescription'],
        pulumi.decodeString,
      ),
      hubDisplayName: pulumi.decodeOptionalInput(
        map['hubDisplayName'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeOptionalInput(map['hubName'], pulumi.decodeString),
      hubSearchKeywords: pulumi.decodeOptionalInput(
        map['hubSearchKeywords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3StorageConfig: pulumi.decodeOptionalObjectInput(
        map['s3StorageConfig'],
        HubS3StorageConfig.fromMap,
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
