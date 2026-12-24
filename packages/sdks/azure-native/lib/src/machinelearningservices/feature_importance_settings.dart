// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class FeatureImportanceSettings {
  /// The mode of operation for computing feature importance.
  final pulumi.Input<dynamic>? mode;

  /// The name of the target column within the input data asset.
  final pulumi.Input<String?>? targetColumn;

  /// Creates a new [FeatureImportanceSettings].
  /// [mode] The mode of operation for computing feature importance.
  /// [targetColumn] The name of the target column within the input data asset.
  new({pulumi.Input<dynamic>? mode, this.targetColumn})
    : mode = mode ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'targetColumn': ?targetColumn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      targetColumn: pulumi.decodeOptionalInput(
        map['targetColumn'],
        pulumi.decodeString,
      ),
    );
  }
}
