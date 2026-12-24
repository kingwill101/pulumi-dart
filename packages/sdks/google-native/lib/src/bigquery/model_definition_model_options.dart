// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Output-only, Beta] Model options used for the first training run. These options are immutable for subsequent training runs. Default values are used for any options not specified in the input query.
class const ModelDefinitionModelOptions({
  final pulumi.Input<List<String>?>? labels,
  final pulumi.Input<String?>? lossType,
  final pulumi.Input<String?>? modelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'lossType': ?lossType,
      'modelType': ?modelType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lossType: pulumi.decodeOptionalInput(
        map['lossType'],
        pulumi.decodeString,
      ),
      modelType: pulumi.decodeOptionalInput(
        map['modelType'],
        pulumi.decodeString,
      ),
    );
  }
}
