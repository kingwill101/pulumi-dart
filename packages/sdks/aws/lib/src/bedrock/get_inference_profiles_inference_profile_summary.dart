// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_inference_profiles_inference_profile_summary_model.dart';

class const GetInferenceProfilesInferenceProfileSummary({
  /// Time at which the inference profile was created.
  required final pulumi.Input<String> createdAt,

  /// Description of the inference profile.
  required final pulumi.Input<String> description,

  /// ARN of the inference profile.
  required final pulumi.Input<String> inferenceProfileArn,

  /// Unique identifier of the inference profile.
  required final pulumi.Input<String> inferenceProfileId,

  /// Name of the inference profile.
  required final pulumi.Input<String> inferenceProfileName,

  /// List of information about each model in the inference profile. See `models` Block.
  required final pulumi.Input<
    List<GetInferenceProfilesInferenceProfileSummaryModel>
  >
  models,

  /// Status of the inference profile. `ACTIVE` means that the inference profile is available to use.
  required final pulumi.Input<String> status,

  /// Filters for inference profiles that match the type you specify. Valid values are: `SYSTEM_DEFINED`, `APPLICATION`.
  required final pulumi.Input<String> type,

  /// Time at which the inference profile was last updated.
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'inferenceProfileArn': inferenceProfileArn,
      'inferenceProfileId': inferenceProfileId,
      'inferenceProfileName': inferenceProfileName,
      'models':
          pulumi.Input.mapInputValue<
            List<GetInferenceProfilesInferenceProfileSummaryModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GetInferenceProfilesInferenceProfileSummaryModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
      'type': type,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      inferenceProfileArn: pulumi.decodeInput(
        map['inferenceProfileArn'],
        pulumi.decodeString,
      ),
      inferenceProfileId: pulumi.decodeInput(
        map['inferenceProfileId'],
        pulumi.decodeString,
      ),
      inferenceProfileName: pulumi.decodeInput(
        map['inferenceProfileName'],
        pulumi.decodeString,
      ),
      models: pulumi.decodeInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInferenceProfilesInferenceProfileSummaryModel.fromMap,
        ),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
