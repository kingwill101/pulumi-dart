// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_data_store_format_metadata_cache.dart';

class const DomainOsNvRamSourceDataStoreFormat({
  /// Configures the metadata cache settings for the data store format within the backing store source.
  final pulumi.Input<DomainOsNvRamSourceDataStoreFormatMetadataCache?>?
  metadataCache,

  /// Specifies the type of the data store format being used in the backing store source.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataCache':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceDataStoreFormatMetadataCache,
            Map<String, dynamic>
          >(metadataCache, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataCache: pulumi.decodeOptionalObjectInput(
        map['metadataCache'],
        DomainOsNvRamSourceDataStoreFormatMetadataCache.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
