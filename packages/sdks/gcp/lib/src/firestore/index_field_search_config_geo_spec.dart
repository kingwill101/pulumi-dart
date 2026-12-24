// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexFieldSearchConfigGeoSpec({
  /// If true, disables GeoJSON indexing for the field. By default, GeoJSON points are indexed.
  /// Firestore GeoPoints are indexed regardless of the value of this field.
  required final pulumi.Input<bool> geoJsonIndexingDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoJsonIndexingDisabled': geoJsonIndexingDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoJsonIndexingDisabled: pulumi.decodeInput(
        map['geoJsonIndexingDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
