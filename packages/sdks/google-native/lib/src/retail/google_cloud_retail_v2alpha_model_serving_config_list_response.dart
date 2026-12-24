// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an ordered combination of valid serving configs, which can be used for `PAGE_OPTIMIZATION` recommendations.
class const GoogleCloudRetailV2alphaModelServingConfigListResponse({
  /// Optional. A set of valid serving configs that may be used for `PAGE_OPTIMIZATION`.
  required final pulumi.Input<List<String>> servingConfigIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'servingConfigIds': servingConfigIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      servingConfigIds: pulumi.decodeInput(
        map['servingConfigIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
