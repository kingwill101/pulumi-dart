// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_smart_reply_model_metadata_training_model_type.dart';

/// Metadata for smart reply models.
class const GoogleCloudDialogflowV2SmartReplyModelMetadata({
  /// Optional. Type of the smart reply model. If not provided, model_type is used.
  final pulumi.Input<
    GoogleCloudDialogflowV2SmartReplyModelMetadataTrainingModelType?
  >?
  trainingModelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trainingModelType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2SmartReplyModelMetadataTrainingModelType,
            String
          >(trainingModelType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trainingModelType: pulumi.decodeEnumOptionalInput(
        map['trainingModelType'],
        GoogleCloudDialogflowV2SmartReplyModelMetadataTrainingModelType
            .fromValue,
      ),
    );
  }
}
