// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_mdev_source.dart';

class const DomainDevicesHostdevSubsysMDev({
  /// Sets the display attributes for the multimedia subsystem device.
  final pulumi.Input<String?>? display,

  /// Specifies the model of the multimedia subsystem device being used by the host device.
  final pulumi.Input<String?>? model,

  /// Configures the video memory settings for the multimedia subsystem device.
  final pulumi.Input<String?>? ramFb,

  /// Defines the source attributes for the multimedia subsystem device.
  final pulumi.Input<DomainDevicesHostdevSubsysMDevSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'display': ?display,
      'model': ?model,
      'ramFb': ?ramFb,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysMDevSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      display: pulumi.decodeOptionalInput(map['display'], pulumi.decodeString),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      ramFb: pulumi.decodeOptionalInput(map['ramFb'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesHostdevSubsysMDevSource.fromMap,
      ),
    );
  }
}
