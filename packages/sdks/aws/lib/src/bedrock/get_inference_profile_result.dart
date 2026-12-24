// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_inference_profile_model.dart';

/// Result data returned by getInferenceProfile.
class const GetInferenceProfileResult({
  /// Time at which the inference profile was created.
  final String? createdAt,

  /// Description of the inference profile.
  final String? description,

  /// ARN of the inference profile.
  final String? inferenceProfileArn,
  final String? inferenceProfileId,

  /// Name of the inference profile.
  final String? inferenceProfileName,

  /// List of information about each model in the inference profile. See `models`.
  final List<GetInferenceProfileModel>? models,
  final String? region,

  /// Status of the inference profile. `ACTIVE` means that the inference profile is available to use.
  final String? status,

  /// Type of the inference profile. `SYSTEM_DEFINED` means that the inference profile is defined by Amazon Bedrock. `APPLICATION` means that the inference profile is defined by the user.
  final String? type,

  /// Time at which the inference profile was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'inferenceProfileArn': ?inferenceProfileArn,
      'inferenceProfileId': ?inferenceProfileId,
      'inferenceProfileName': ?inferenceProfileName,
      'models': ?switch (models) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInferenceProfileModel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'status': ?status,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      inferenceProfileArn: pulumi.decodeOptional(
        map['inferenceProfileArn'],
        pulumi.decodeString,
      ),
      inferenceProfileId: pulumi.decodeOptional(
        map['inferenceProfileId'],
        pulumi.decodeString,
      ),
      inferenceProfileName: pulumi.decodeOptional(
        map['inferenceProfileName'],
        pulumi.decodeString,
      ),
      models: pulumi.decodeOptional(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, GetInferenceProfileModel.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
