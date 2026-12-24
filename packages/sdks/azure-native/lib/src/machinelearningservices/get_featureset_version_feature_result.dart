// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFeaturesetVersionFeature.
class GetFeaturesetVersionFeatureResult {
  /// Specifies type
  final String? dataType;

  /// Specifies description
  final String? description;

  /// Specifies name
  final String? featureName;

  /// Specifies tags
  final Map<String, String>? tags;

  /// Creates a new [GetFeaturesetVersionFeatureResult].
  /// [dataType] Specifies type
  /// [description] Specifies description
  /// [featureName] Specifies name
  /// [tags] Specifies tags
  new({String? dataType, this.description, this.featureName, this.tags})
    : dataType = dataType ?? 'String';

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
      dataType: pulumi.decodeOptional(map['dataType'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      featureName: pulumi.decodeOptional(
        map['featureName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
