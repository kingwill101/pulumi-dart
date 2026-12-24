// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_data_store_format_metadata_cache.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceDataStoreFormat({
  /// Configures the metadata cache settings for the data store format within the backing store source.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceDataStoreFormatMetadataCache?
  >?
  metadataCache,

  /// Specifies the type of the data store format being used in the backing store source.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataCache':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceDataStoreFormatMetadataCache,
            Map<String, dynamic>
          >(metadataCache, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataCache: pulumi.decodeOptionalObjectInput(
        map['metadataCache'],
        DomainDevicesDiskMirrorBackingStoreSourceDataStoreFormatMetadataCache
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
