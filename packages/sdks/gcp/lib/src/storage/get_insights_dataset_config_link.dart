// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInsightsDatasetConfigLink({
  /// Dataset name for the linked DatasetConfig.
  required final pulumi.Input<String> dataset,

  /// State of the linked DatasetConfig.
  required final pulumi.Input<bool> linked,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataset': dataset, 'linked': linked};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      linked: pulumi.decodeInput(map['linked'], pulumi.decodeBool),
    );
  }
}
