// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data processing location.
class const MapsAccountPropertiesResponseLocations({
  /// The location name.
  required final pulumi.Input<String> locationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locationName': locationName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationName: pulumi.decodeInput(
        map['locationName'],
        pulumi.decodeString,
      ),
    );
  }
}
