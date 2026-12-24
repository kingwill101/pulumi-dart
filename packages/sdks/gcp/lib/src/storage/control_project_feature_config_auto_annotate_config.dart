// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_project_feature_config_auto_annotate_config_model.dart';

class const ControlProjectFeatureConfigAutoAnnotateConfig({
  /// The list of unique models used to generate annotations. Each model is identified by
  /// its `name`.
  /// Structure is documented below.
  required final pulumi.Input<
    List<ControlProjectFeatureConfigAutoAnnotateConfigModel>
  >
  models,

  /// The geographic location (case-sensitive) where data is processed. Currently, only
  /// multi-region locations such as `us`, `eu`, or `asia` are supported.
  /// To avoid duplicate billing, configure exactly one processing location for each bucket
  /// and model combination. If you configure multiple processing locations for the same
  /// bucket and model across different feature configurations, a separate annotation run is
  /// triggered in each location, and you're billed for each resulting annotation.
  required final pulumi.Input<String> processingLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'models':
          pulumi.Input.mapInputValue<
            List<ControlProjectFeatureConfigAutoAnnotateConfigModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  ControlProjectFeatureConfigAutoAnnotateConfigModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processingLocation': processingLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      models: pulumi.decodeInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          ControlProjectFeatureConfigAutoAnnotateConfigModel.fromMap,
        ),
      ),
      processingLocation: pulumi.decodeInput(
        map['processingLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
