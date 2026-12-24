// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigLinuxNodeConfigHugepagesConfig({
  /// Amount of 1G hugepages.
  final pulumi.Input<int?>? hugepageSize1g,

  /// Amount of 2M hugepages.
  final pulumi.Input<int?>? hugepageSize2m,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hugepageSize1g': ?hugepageSize1g,
      'hugepageSize2m': ?hugepageSize2m,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hugepageSize1g: pulumi.decodeOptionalInput(
        map['hugepageSize1g'],
        pulumi.decodeInt,
      ),
      hugepageSize2m: pulumi.decodeOptionalInput(
        map['hugepageSize2m'],
        pulumi.decodeInt,
      ),
    );
  }
}
