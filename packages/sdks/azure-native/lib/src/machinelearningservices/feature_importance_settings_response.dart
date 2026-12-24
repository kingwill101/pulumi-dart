// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class FeatureImportanceSettingsResponse {
  /// The mode of operation for computing feature importance.
  final pulumi.Input<String?>? mode;

  /// The name of the target column within the input data asset.
  final pulumi.Input<String?>? targetColumn;

  /// Creates a new [FeatureImportanceSettingsResponse].
  /// [mode] The mode of operation for computing feature importance.
  /// [targetColumn] The name of the target column within the input data asset.
  new({pulumi.Input<String?>? mode, this.targetColumn})
    : mode = mode ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'targetColumn': ?targetColumn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      targetColumn: pulumi.decodeOptionalInput(
        map['targetColumn'],
        pulumi.decodeString,
      ),
    );
  }
}
