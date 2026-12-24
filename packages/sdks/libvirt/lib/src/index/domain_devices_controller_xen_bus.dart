// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesControllerXenBus({
  /// Sets the maximum number of event channels supported by the Xen bus controller device.
  final pulumi.Input<double?>? maxEventChannels,

  /// Configures the maximum number of grant frames allowed for the Xen bus controller device.
  final pulumi.Input<double?>? maxGrantFrames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxEventChannels': ?maxEventChannels,
      'maxGrantFrames': ?maxGrantFrames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxEventChannels: pulumi.decodeOptionalInput(
        map['maxEventChannels'],
        pulumi.decodeNumber,
      ),
      maxGrantFrames: pulumi.decodeOptionalInput(
        map['maxGrantFrames'],
        pulumi.decodeNumber,
      ),
    );
  }
}
