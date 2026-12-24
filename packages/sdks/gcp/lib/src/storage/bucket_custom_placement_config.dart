// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketCustomPlacementConfig({
  /// The list of individual regions that comprise a dual-region bucket. See [Cloud Storage bucket locations](https://cloud.google.com/storage/docs/dual-regions#availability) for a list of acceptable regions. **Note**: If any of the dataLocations changes, it will [recreate the bucket](https://cloud.google.com/storage/docs/locations#key-concepts).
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
