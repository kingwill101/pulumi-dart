// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_caps_misc_source.dart';

class const DomainDevicesHostdevCapsMisc({
  /// Specifies the source attributes for the miscellaneous capabilities of the host device.
  final pulumi.Input<DomainDevicesHostdevCapsMiscSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevCapsMiscSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesHostdevCapsMiscSource.fromMap,
      ),
    );
  }
}
