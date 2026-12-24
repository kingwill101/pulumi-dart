// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_format.dart';
import 'domain_devices_disk_backing_store_source.dart';

class const DomainDevicesDiskBackingStore({
  /// Defines the format of the data store used in the backing store source configuration.
  final pulumi.Input<DomainDevicesDiskBackingStoreFormat?>? format,

  /// Sets the index for the backing store in relation to other backing stores, managing their order and priority.
  final pulumi.Input<double?>? index,

  /// Specifies the source of the backing store, determining its origin and how it is accessed.
  final pulumi.Input<DomainDevicesDiskBackingStoreSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'index': ?index,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        DomainDevicesDiskBackingStoreFormat.fromMap,
      ),
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeNumber),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesDiskBackingStoreSource.fromMap,
      ),
    );
  }
}
