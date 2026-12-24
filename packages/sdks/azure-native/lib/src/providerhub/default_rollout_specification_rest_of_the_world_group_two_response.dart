// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The rest of the world group two region configuration.
class const DefaultRolloutSpecificationRestOfTheWorldGroupTwoResponse({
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
