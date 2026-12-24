// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration_expanded_prefixes_data_export_storage_lens_table_destination_encryption.dart';

class const StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportStorageLensTableDestination({
  /// Whether S3 Storage Lens export to S3 tables is enabled.
  required final pulumi.Input<bool> enabled,

  /// Encryption of the metrics exports in this S3 tables bucket. See `encryption` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportStorageLensTableDestinationEncryption?
  >?
  encryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportStorageLensTableDestinationEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportStorageLensTableDestinationEncryption
            .fromMap,
      ),
    );
  }
}
