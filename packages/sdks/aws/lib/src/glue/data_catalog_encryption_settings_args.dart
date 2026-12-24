// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_catalog_encryption_settings_data_catalog_encryption_settings.dart';

/// {@template pulumi_glue_data_catalog_encryption_settings_data_catalog_encryption_settings_args_doc}
/// The set of arguments for DataCatalogEncryptionSettings.
/// {@endtemplate}
/// {@macro pulumi_glue_data_catalog_encryption_settings_data_catalog_encryption_settings_args_doc}
class const DataCatalogEncryptionSettingsArgs({
  /// ID of the Data Catalog to set the security configuration for. If none is provided, the AWS account ID is used by default.
  final pulumi.Input<String?>? catalogId,

  /// Security configuration to set. see `dataCatalogEncryptionSettings` Block.
  required final pulumi.Input<
    DataCatalogEncryptionSettingsDataCatalogEncryptionSettings
  >
  dataCatalogEncryptionSettings,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'dataCatalogEncryptionSettings':
          pulumi.Input.mapInputValue<
            DataCatalogEncryptionSettingsDataCatalogEncryptionSettings,
            Map<String, dynamic>
          >(dataCatalogEncryptionSettings, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      dataCatalogEncryptionSettings: pulumi.decodeObjectInput(
        map['dataCatalogEncryptionSettings'],
        DataCatalogEncryptionSettingsDataCatalogEncryptionSettings.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
