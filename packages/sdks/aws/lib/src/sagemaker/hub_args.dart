// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_s3_storage_config.dart';

/// {@template pulumi_sagemaker_hub_hub_args_doc}
/// The set of arguments for Hub.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_hub_hub_args_doc}
class const HubArgs({
  /// A description of the hub.
  required final pulumi.Input<String> hubDescription,

  /// The display name of the hub.
  final pulumi.Input<String?>? hubDisplayName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The searchable keywords for the hub.
  final pulumi.Input<List<String>?>? hubSearchKeywords,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The Amazon S3 storage configuration for the hub. See S3 Storage Config details below.
  final pulumi.Input<HubS3StorageConfig?>? s3StorageConfig,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubDescription': hubDescription,
      'hubDisplayName': ?hubDisplayName,
      'hubName': hubName,
      'hubSearchKeywords': ?hubSearchKeywords,
      'region': ?region,
      's3StorageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HubS3StorageConfig,
            Map<String, dynamic>
          >(s3StorageConfig, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubDescription: pulumi.decodeInput(
        map['hubDescription'],
        pulumi.decodeString,
      ),
      hubDisplayName: pulumi.decodeOptionalInput(
        map['hubDisplayName'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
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
    );
  }
}
