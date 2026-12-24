// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_coalesce_rx_frames.dart';

class const DomainDevicesInterfaceCoalesceRx({
  /// Configures frame settings for received packets in coalescing, impacting how received packets are grouped for processing.
  final pulumi.Input<DomainDevicesInterfaceCoalesceRxFrames?>? frames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frames':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceCoalesceRxFrames,
            Map<String, dynamic>
          >(frames, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frames: pulumi.decodeOptionalObjectInput(
        map['frames'],
        DomainDevicesInterfaceCoalesceRxFrames.fromMap,
      ),
    );
  }
}
