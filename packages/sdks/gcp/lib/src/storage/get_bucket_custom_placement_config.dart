// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketCustomPlacementConfig({
  /// The list of individual regions that comprise a dual-region bucket. See the docs for a list of acceptable regions. Note: If any of the dataLocations changes, it will recreate the bucket.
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
