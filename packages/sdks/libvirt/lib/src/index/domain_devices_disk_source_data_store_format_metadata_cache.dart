// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_source_data_store_format_metadata_cache_max_size.dart';

class const DomainDevicesDiskSourceDataStoreFormatMetadataCache({
  /// Sets the maximum size for the metadata cache in the data store format configuration.
  final pulumi.Input<
    DomainDevicesDiskSourceDataStoreFormatMetadataCacheMaxSize?
  >?
  maxSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxSize':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceDataStoreFormatMetadataCacheMaxSize,
            Map<String, dynamic>
          >(maxSize, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxSize: pulumi.decodeOptionalObjectInput(
        map['maxSize'],
        DomainDevicesDiskSourceDataStoreFormatMetadataCacheMaxSize.fromMap,
      ),
    );
  }
}
