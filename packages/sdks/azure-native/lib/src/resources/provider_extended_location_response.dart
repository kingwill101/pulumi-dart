// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The provider extended location.
class const ProviderExtendedLocationResponse({
  /// The extended locations for the azure location.
  final pulumi.Input<List<String>?>? extendedLocations,

  /// The azure location.
  final pulumi.Input<String?>? location,

  /// The extended location type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocations': ?extendedLocations,
      'location': ?location,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocations: pulumi.decodeOptionalInput(
        map['extendedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
