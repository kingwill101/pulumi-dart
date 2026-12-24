// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_caps_storage_source.dart';

class const DomainDevicesHostdevCapsStorage({
  /// Sets the source attributes for the host device's storage capabilities.
  final pulumi.Input<DomainDevicesHostdevCapsStorageSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevCapsStorageSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesHostdevCapsStorageSource.fromMap,
      ),
    );
  }
}
