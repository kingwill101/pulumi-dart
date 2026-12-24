// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_group_feature_definition_collection_config_vector_config.dart';

class const FeatureGroupFeatureDefinitionCollectionConfig({
  final pulumi.Input<
    FeatureGroupFeatureDefinitionCollectionConfigVectorConfig?
  >?
  vectorConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vectorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureGroupFeatureDefinitionCollectionConfigVectorConfig,
            Map<String, dynamic>
          >(vectorConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vectorConfig: pulumi.decodeOptionalObjectInput(
        map['vectorConfig'],
        FeatureGroupFeatureDefinitionCollectionConfigVectorConfig.fromMap,
      ),
    );
  }
}
