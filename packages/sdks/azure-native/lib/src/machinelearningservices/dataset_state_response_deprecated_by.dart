// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to better Dataset or a Definition
class const DatasetStateResponseDeprecatedBy({
  /// Unique Dataset identifier.
  required final pulumi.Input<String> datasetId,

  /// Definition Version
  final pulumi.Input<String?>? definitionVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'definitionVersion': ?definitionVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      definitionVersion: pulumi.decodeOptionalInput(
        map['definitionVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
