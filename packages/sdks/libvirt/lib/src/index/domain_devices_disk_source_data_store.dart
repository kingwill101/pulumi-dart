// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_source_data_store_format.dart';

class const DomainDevicesDiskSourceDataStore({
  /// Defines the format of the data store used in the backing store source configuration.
  final pulumi.Input<DomainDevicesDiskSourceDataStoreFormat?>? format,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceDataStoreFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        DomainDevicesDiskSourceDataStoreFormat.fromMap,
      ),
    );
  }
}
