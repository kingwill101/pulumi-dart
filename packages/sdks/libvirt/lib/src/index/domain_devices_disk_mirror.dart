// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store.dart';
import 'domain_devices_disk_mirror_format.dart';
import 'domain_devices_disk_mirror_source.dart';

class const DomainDevicesDiskMirror({
  /// Specifies the backing store settings for the mirrored disk, determining its source and configuration.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStore?>? backingStore,

  /// Defines the format of the data store used in the backing store source configuration.
  final pulumi.Input<DomainDevicesDiskMirrorFormat?>? format,

  /// Configures the job identifier associated with the disk mirror operation.
  final pulumi.Input<String?>? job,

  /// Indicates whether the disk mirror is ready for use.
  final pulumi.Input<String?>? ready,

  /// Specifies the source of the backing store, determining its origin and how it is accessed.
  final pulumi.Input<DomainDevicesDiskMirrorSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backingStore':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStore,
            Map<String, dynamic>
          >(backingStore, (value) => value.toMap()),
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'job': ?job,
      'ready': ?ready,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backingStore: pulumi.decodeOptionalObjectInput(
        map['backingStore'],
        DomainDevicesDiskMirrorBackingStore.fromMap,
      ),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        DomainDevicesDiskMirrorFormat.fromMap,
      ),
      job: pulumi.decodeOptionalInput(map['job'], pulumi.decodeString),
      ready: pulumi.decodeOptionalInput(map['ready'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesDiskMirrorSource.fromMap,
      ),
    );
  }
}
