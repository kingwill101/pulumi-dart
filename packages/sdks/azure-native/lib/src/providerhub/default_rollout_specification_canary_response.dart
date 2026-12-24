// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The canary traffic region configuration.
class const DefaultRolloutSpecificationCanaryResponse({
  /// The regions.
  final pulumi.Input<List<String>?>? regions,

  /// The skip regions.
  final pulumi.Input<List<String>?>? skipRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regions': ?regions, 'skipRegions': ?skipRegions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skipRegions: pulumi.decodeOptionalInput(
        map['skipRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
