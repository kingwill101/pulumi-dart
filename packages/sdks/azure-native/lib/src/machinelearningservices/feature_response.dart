// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dto object representing feature
class FeatureResponse {
  /// Specifies type
  final pulumi.Input<String?>? dataType;

  /// Specifies description
  final pulumi.Input<String?>? description;

  /// Specifies name
  final pulumi.Input<String?>? featureName;

  /// Specifies tags
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [FeatureResponse].
  /// [dataType] Specifies type
  /// [description] Specifies description
  /// [featureName] Specifies name
  /// [tags] Specifies tags
  new({
    pulumi.Input<String?>? dataType,
    this.description,
    this.featureName,
    this.tags,
  }) : dataType = dataType ?? pulumi.Input.fromValue('String');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': ?dataType,
      'description': ?description,
      'featureName': ?featureName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
