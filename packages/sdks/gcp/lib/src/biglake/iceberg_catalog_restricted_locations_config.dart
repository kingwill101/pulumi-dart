// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergCatalogRestrictedLocationsConfig({
  /// A list of GCS locations (e.g., `gs://my-other-bucket/...`) that are
  /// permitted for use by resources within this catalog. Each entry can be
  /// either a GCS bucket or a path within it.
  final pulumi.Input<List<String>?>? restrictedLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'restrictedLocations': ?restrictedLocations};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      restrictedLocations: pulumi.decodeOptionalInput(
        map['restrictedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
