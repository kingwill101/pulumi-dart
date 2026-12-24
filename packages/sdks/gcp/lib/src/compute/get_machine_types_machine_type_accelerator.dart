// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMachineTypesMachineTypeAccelerator({
  /// Number of accelerator cards exposed to the guest.
  required final pulumi.Input<int> guestAcceleratorCount,

  /// The accelerator type resource name, not a full URL, e.g. `nvidia-tesla-t4`.
  required final pulumi.Input<String> guestAcceleratorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestAcceleratorCount': guestAcceleratorCount,
      'guestAcceleratorType': guestAcceleratorType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestAcceleratorCount: pulumi.decodeInput(
        map['guestAcceleratorCount'],
        pulumi.decodeInt,
      ),
      guestAcceleratorType: pulumi.decodeInput(
        map['guestAcceleratorType'],
        pulumi.decodeString,
      ),
    );
  }
}
