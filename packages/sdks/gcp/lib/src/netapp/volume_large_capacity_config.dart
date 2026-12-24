// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeLargeCapacityConfig({
  /// The number of internal constituents (e.g., FlexVols) for this large volume.
  /// The minimum number of constituents is 2.
  final pulumi.Input<int?>? constituentCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'constituentCount': ?constituentCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constituentCount: pulumi.decodeOptionalInput(
        map['constituentCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
