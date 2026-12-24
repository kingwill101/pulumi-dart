// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the user intent of the proximity placement group.
class const ProximityPlacementGroupPropertiesIntentResponse({
  /// Specifies possible sizes of virtual machines that can be created in the proximity placement group.
  final pulumi.Input<List<String>?>? vmSizes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vmSizes': ?vmSizes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vmSizes: pulumi.decodeOptionalInput(
        map['vmSizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
