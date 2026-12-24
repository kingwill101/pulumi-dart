// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_catalog_encryption_settings_data_catalog_encryption_setting.dart';

/// Result data returned by getDataCatalogEncryptionSettings.
class const GetDataCatalogEncryptionSettingsResult({
  final String? catalogId,

  /// Security configuration to set. see `dataCatalogEncryptionSettings` Block.
  final List<GetDataCatalogEncryptionSettingsDataCatalogEncryptionSetting>?
  dataCatalogEncryptionSettings,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'dataCatalogEncryptionSettings': ?switch (dataCatalogEncryptionSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataCatalogEncryptionSettingsDataCatalogEncryptionSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptional(map['catalogId'], pulumi.decodeString),
      dataCatalogEncryptionSettings: pulumi.decodeOptional(
        map['dataCatalogEncryptionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCatalogEncryptionSettingsDataCatalogEncryptionSetting.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
