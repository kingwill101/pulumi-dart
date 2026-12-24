// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of Android device configuration permutations is defined by the the cross-product of the given axes. Internally, the given AndroidMatrix will be expanded into a set of AndroidDevices. Only supported permutations will be instantiated. Invalid permutations (e.g., incompatible models/versions) are ignored.
class const AndroidMatrixResponse({
  /// The ids of the set of Android device to be used. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<List<String>> androidModelIds,

  /// The ids of the set of Android OS version to be used. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<List<String>> androidVersionIds,

  /// The set of locales the test device will enable for testing. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<List<String>> locales,

  /// The set of orientations to test with. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<List<String>> orientations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidModelIds': androidModelIds,
      'androidVersionIds': androidVersionIds,
      'locales': locales,
      'orientations': orientations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidModelIds: pulumi.decodeInput(
        map['androidModelIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      androidVersionIds: pulumi.decodeInput(
        map['androidVersionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locales: pulumi.decodeInput(
        map['locales'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      orientations: pulumi.decodeInput(
        map['orientations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
