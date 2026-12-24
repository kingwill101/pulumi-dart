// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsDatasetConfigLink({
  /// (Output)
  /// Dataset name for the linked DatasetConfig.
  final pulumi.Input<String?>? dataset,

  /// (Output)
  /// State of the linked DatasetConfig.
  final pulumi.Input<bool?>? linked,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataset': ?dataset, 'linked': ?linked};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalInput(map['dataset'], pulumi.decodeString),
      linked: pulumi.decodeOptionalInput(map['linked'], pulumi.decodeBool),
    );
  }
}
