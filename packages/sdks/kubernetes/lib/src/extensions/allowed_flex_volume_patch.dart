// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AllowedFlexVolume represents a single Flexvolume that is allowed to be used. Deprecated: use AllowedFlexVolume from policy API Group instead.
class const AllowedFlexVolumePatch({
  /// driver is the name of the Flexvolume driver.
  final pulumi.Input<String?>? driver,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'driver': ?driver};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
    );
  }
}
