// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_feature_store_online_serving_config_scaling.dart';

class const AiFeatureStoreOnlineServingConfig({
  /// The number of nodes for each cluster. The number of nodes will not scale automatically but can be scaled manually by providing different values when updating.
  final pulumi.Input<int?>? fixedNodeCount,

  /// Online serving scaling configuration. Only one of fixedNodeCount and scaling can be set. Setting one will reset the other.
  /// Structure is documented below.
  final pulumi.Input<AiFeatureStoreOnlineServingConfigScaling?>? scaling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedNodeCount': ?fixedNodeCount,
      'scaling':
          ?pulumi.Input.mapOptionalInputValue<
            AiFeatureStoreOnlineServingConfigScaling,
            Map<String, dynamic>
          >(scaling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedNodeCount: pulumi.decodeOptionalInput(
        map['fixedNodeCount'],
        pulumi.decodeInt,
      ),
      scaling: pulumi.decodeOptionalObjectInput(
        map['scaling'],
        AiFeatureStoreOnlineServingConfigScaling.fromMap,
      ),
    );
  }
}
