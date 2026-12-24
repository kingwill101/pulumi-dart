// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies options for controlling advanced machine features.
class const AdvancedMachineFeaturesSqladminV1beta4({
  /// The number of threads per physical core.
  final pulumi.Input<int?>? threadsPerCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'threadsPerCore': ?threadsPerCore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      threadsPerCore: pulumi.decodeOptionalInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
    );
  }
}
