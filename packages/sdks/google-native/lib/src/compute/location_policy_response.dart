// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for location policy among multiple possible locations (e.g. preferences for zone selection among zones in a single region).
class const LocationPolicyResponse({
  /// Location configurations mapped by location name. Currently only zone names are supported and must be represented as valid internal URLs, such as zones/us-central1-a.
  required final pulumi.Input<Map<String, String>> locations,

  /// Strategy for distributing VMs across zones in a region.
  required final pulumi.Input<String> targetShape,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': locations,
      'targetShape': targetShape,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetShape: pulumi.decodeInput(map['targetShape'], pulumi.decodeString),
    );
  }
}
