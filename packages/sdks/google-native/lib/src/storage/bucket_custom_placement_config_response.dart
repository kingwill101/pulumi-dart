// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The bucket's custom placement configuration for Custom Dual Regions.
class const BucketCustomPlacementConfigResponse({
  /// The list of regional locations in which data is placed.
  required final pulumi.Input<List<String>> dataLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataLocations': dataLocations};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLocations: pulumi.decodeInput(
        map['dataLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
