// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLocationsLocation({
  /// The friendly name for this location, typically a nearby city name. For example, "Tokyo".
  required final pulumi.Input<String> displayName,

  /// Cross-service attributes for the location. For example `{"cloud.googleapis.com/region": "us-east1"}`.
  required final pulumi.Input<Map<String, String>> labels,

  /// The canonical id for this location. For example: "us-east1"..
  required final pulumi.Input<String> locationId,

  /// Service-specific metadata. For example the available capacity at the given location.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Resource name for the location, which may vary between implementations. For example: "projects/example-project/locations/us-east1".
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'labels': labels,
      'locationId': locationId,
      'metadata': metadata,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      locationId: pulumi.decodeInput(map['locationId'], pulumi.decodeString),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
