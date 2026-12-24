// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_fulfillment_feature_type.dart';

/// Whether fulfillment is enabled for the specific feature.
class const GoogleCloudDialogflowV2FulfillmentFeature({
  /// The type of the feature that enabled for fulfillment.
  final pulumi.Input<GoogleCloudDialogflowV2FulfillmentFeatureType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2FulfillmentFeatureType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudDialogflowV2FulfillmentFeatureType.fromValue,
      ),
    );
  }
}
