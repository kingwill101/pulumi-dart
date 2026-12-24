// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInsightsDatasetConfigIncludeCloudStorageLocation({
  /// The list of cloud storage locations to include in the DatasetConfig.
  required final pulumi.Input<List<String>> locations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locations': locations};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
