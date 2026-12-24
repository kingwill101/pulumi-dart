// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration.dart';

/// Input properties used for looking up and filtering StorageLensConfiguration resources.
class const StorageLensConfigurationState({
  /// AWS account ID for the S3 Storage Lens configuration. Defaults to automatically determined account ID of the AWS provider.
  final pulumi.Input<String?>? accountId,

  /// ARN of the S3 Storage Lens configuration.
  final pulumi.Input<String?>? arn,

  /// ID of the S3 Storage Lens configuration.
  final pulumi.Input<String?>? configId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// S3 Storage Lens configuration. See `storageLensConfiguration` below for more details.
  final pulumi.Input<StorageLensConfigurationStorageLensConfiguration?>?
  storageLensConfiguration,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'arn': ?arn,
      'configId': ?configId,
      'region': ?region,
      'storageLensConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfiguration,
            Map<String, dynamic>
          >(storageLensConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configId: pulumi.decodeOptionalInput(
        map['configId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageLensConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageLensConfiguration'],
        StorageLensConfigurationStorageLensConfiguration.fromMap,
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
