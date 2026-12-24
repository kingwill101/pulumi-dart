// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UnitMaintenance({
  /// If present, it fixes the release on the unit until the given time; i.e.
  /// changes to the release field will be rejected. Rollouts should and will
  /// also respect this by not requesting an upgrade in the first place.
  final pulumi.Input<String?>? pinnedUntilTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pinnedUntilTime': ?pinnedUntilTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pinnedUntilTime: pulumi.decodeOptionalInput(
        map['pinnedUntilTime'],
        pulumi.decodeString,
      ),
    );
  }
}
