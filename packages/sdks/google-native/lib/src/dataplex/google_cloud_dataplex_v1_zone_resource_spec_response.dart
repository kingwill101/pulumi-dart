// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for resources attached as assets within a zone.
class const GoogleCloudDataplexV1ZoneResourceSpecResponse({
  /// Immutable. The location type of the resources that are allowed to be attached to the assets within this zone.
  required final pulumi.Input<String> locationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locationType': locationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationType: pulumi.decodeInput(
        map['locationType'],
        pulumi.decodeString,
      ),
    );
  }
}
