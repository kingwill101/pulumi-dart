// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile({
  /// Specifies the size of the swap space in gibibytes (GiB).
  final pulumi.Input<int?>? swapSizeGib,

  /// Specifies the size of the swap space as a percentage of the ephemeral local SSD capacity.
  final pulumi.Input<int?>? swapSizePercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'swapSizeGib': ?swapSizeGib,
      'swapSizePercent': ?swapSizePercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      swapSizeGib: pulumi.decodeOptionalInput(
        map['swapSizeGib'],
        pulumi.decodeInt,
      ),
      swapSizePercent: pulumi.decodeOptionalInput(
        map['swapSizePercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
