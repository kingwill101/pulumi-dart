// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_group_feature_definition_collection_config.dart';

class const FeatureGroupFeatureDefinition({
  final pulumi.Input<FeatureGroupFeatureDefinitionCollectionConfig?>?
  collectionConfig,
  final pulumi.Input<String?>? collectionType,

  /// The name of a feature. `featureName` cannot be any of the following: `isDeleted`, `writeTime`, `apiInvocationTime`.
  final pulumi.Input<String?>? featureName,

  /// The value type of a feature. Valid values are `Integral`, `Fractional`, or `String`.
  final pulumi.Input<String?>? featureType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureGroupFeatureDefinitionCollectionConfig,
            Map<String, dynamic>
          >(collectionConfig, (value) => value.toMap()),
      'collectionType': ?collectionType,
      'featureName': ?featureName,
      'featureType': ?featureType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionConfig: pulumi.decodeOptionalObjectInput(
        map['collectionConfig'],
        FeatureGroupFeatureDefinitionCollectionConfig.fromMap,
      ),
      collectionType: pulumi.decodeOptionalInput(
        map['collectionType'],
        pulumi.decodeString,
      ),
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      featureType: pulumi.decodeOptionalInput(
        map['featureType'],
        pulumi.decodeString,
      ),
    );
  }
}
