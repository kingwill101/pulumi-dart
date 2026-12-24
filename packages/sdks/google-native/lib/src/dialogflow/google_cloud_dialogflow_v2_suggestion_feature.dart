// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_suggestion_feature_type.dart';

/// The type of Human Agent Assistant API suggestion to perform, and the maximum number of results to return for that type. Multiple `Feature` objects can be specified in the `features` list.
class const GoogleCloudDialogflowV2SuggestionFeature({
  /// Type of Human Agent Assistant API feature to request.
  final pulumi.Input<GoogleCloudDialogflowV2SuggestionFeatureType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2SuggestionFeatureType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudDialogflowV2SuggestionFeatureType.fromValue,
      ),
    );
  }
}
