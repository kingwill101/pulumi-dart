// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceCoalesceRxFrames({
  /// Sets the maximum number of frames that can be coalesced for received packets, influencing performance characteristics.
  final pulumi.Input<double?>? max,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeNumber),
    );
  }
}
