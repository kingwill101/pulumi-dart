// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration.dart';

/// {@template pulumi_s3_control_storage_lens_configuration_storage_lens_configuration_args_doc}
/// The set of arguments for StorageLensConfiguration.
/// {@endtemplate}
/// {@macro pulumi_s3_control_storage_lens_configuration_storage_lens_configuration_args_doc}
class const StorageLensConfigurationArgs({
  /// AWS account ID for the S3 Storage Lens configuration. Defaults to automatically determined account ID of the AWS provider.
  final pulumi.Input<String?>? accountId,

  /// ID of the S3 Storage Lens configuration.
  required final pulumi.Input<String> configId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// S3 Storage Lens configuration. See `storageLensConfiguration` below for more details.
  required final pulumi.Input<StorageLensConfigurationStorageLensConfiguration>
  storageLensConfiguration,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'configId': configId,
      'region': ?region,
      'storageLensConfiguration':
          pulumi.Input.mapInputValue<
            StorageLensConfigurationStorageLensConfiguration,
            Map<String, dynamic>
          >(storageLensConfiguration, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      configId: pulumi.decodeInput(map['configId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageLensConfiguration: pulumi.decodeObjectInput(
        map['storageLensConfiguration'],
        StorageLensConfigurationStorageLensConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
