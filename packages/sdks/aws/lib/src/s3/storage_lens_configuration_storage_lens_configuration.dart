// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration_account_level.dart';
import 'storage_lens_configuration_storage_lens_configuration_aws_org.dart';
import 'storage_lens_configuration_storage_lens_configuration_data_export.dart';
import 'storage_lens_configuration_storage_lens_configuration_exclude.dart';
import 'storage_lens_configuration_storage_lens_configuration_expanded_prefixes_data_export.dart';
import 'storage_lens_configuration_storage_lens_configuration_include.dart';

class const StorageLensConfigurationStorageLensConfiguration({
  /// Account-level configurations of the S3 Storage Lens configuration. See `accountLevel` below for more details.
  required final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevel
  >
  accountLevel,

  /// Amazon Web Services organization for the S3 Storage Lens configuration. See `awsOrg` below for more details.
  final pulumi.Input<StorageLensConfigurationStorageLensConfigurationAwsOrg?>?
  awsOrg,

  /// Properties of S3 Storage Lens metrics export including the destination, schema and format. See `dataExport` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationDataExport?
  >?
  dataExport,

  /// Whether the S3 Storage Lens configuration is enabled.
  required final pulumi.Input<bool> enabled,

  /// What is excluded in this configuration. Conflicts with `include`. See `exclude` below for more details.
  final pulumi.Input<StorageLensConfigurationStorageLensConfigurationExclude?>?
  exclude,

  /// Configuration for the S3 Storage Lens expanded prefix metrics report. Unlike the default Storage Lens metrics report, the enhanced prefix metrics report includes all S3 Storage Lens storage and activity data related to the full list of prefixes in your Storage Lens configuration. See `expandedPrefixesDataExport` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExport?
  >?
  expandedPrefixesDataExport,

  /// What is included in this configuration. Conflicts with `exclude`. See `include` below for more details.
  final pulumi.Input<StorageLensConfigurationStorageLensConfigurationInclude?>?
  include,

  /// Prefix delimiter used for object keys in this S3 Storage Lens configuration.
  final pulumi.Input<String?>? prefixDelimiter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountLevel':
          pulumi.Input.mapInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevel,
            Map<String, dynamic>
          >(accountLevel, (value) => value.toMap()),
      'awsOrg':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAwsOrg,
            Map<String, dynamic>
          >(awsOrg, (value) => value.toMap()),
      'dataExport':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationDataExport,
            Map<String, dynamic>
          >(dataExport, (value) => value.toMap()),
      'enabled': enabled,
      'exclude':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationExclude,
            Map<String, dynamic>
          >(exclude, (value) => value.toMap()),
      'expandedPrefixesDataExport':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExport,
            Map<String, dynamic>
          >(expandedPrefixesDataExport, (value) => value.toMap()),
      'include':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationInclude,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
      'prefixDelimiter': ?prefixDelimiter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountLevel: pulumi.decodeObjectInput(
        map['accountLevel'],
        StorageLensConfigurationStorageLensConfigurationAccountLevel.fromMap,
      ),
      awsOrg: pulumi.decodeOptionalObjectInput(
        map['awsOrg'],
        StorageLensConfigurationStorageLensConfigurationAwsOrg.fromMap,
      ),
      dataExport: pulumi.decodeOptionalObjectInput(
        map['dataExport'],
        StorageLensConfigurationStorageLensConfigurationDataExport.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      exclude: pulumi.decodeOptionalObjectInput(
        map['exclude'],
        StorageLensConfigurationStorageLensConfigurationExclude.fromMap,
      ),
      expandedPrefixesDataExport: pulumi.decodeOptionalObjectInput(
        map['expandedPrefixesDataExport'],
        StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExport
            .fromMap,
      ),
      include: pulumi.decodeOptionalObjectInput(
        map['include'],
        StorageLensConfigurationStorageLensConfigurationInclude.fromMap,
      ),
      prefixDelimiter: pulumi.decodeOptionalInput(
        map['prefixDelimiter'],
        pulumi.decodeString,
      ),
    );
  }
}
