// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The medium traffic region configuration.
class const DefaultRolloutSpecificationMediumTrafficResponse({
  final pulumi.Input<List<String>?>? regions,

  /// The wait duration.
  final pulumi.Input<String?>? waitDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regions': ?regions,
      'waitDuration': ?waitDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      waitDuration: pulumi.decodeOptionalInput(
        map['waitDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
