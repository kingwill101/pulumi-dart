// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies options for controlling advanced machine features.
class const AdvancedMachineFeaturesResponseSqladminV1beta4({
  /// The number of threads per physical core.
  required final pulumi.Input<int> threadsPerCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'threadsPerCore': threadsPerCore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      threadsPerCore: pulumi.decodeInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
    );
  }
}
