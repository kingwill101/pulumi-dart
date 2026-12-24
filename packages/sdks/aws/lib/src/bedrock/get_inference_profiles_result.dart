// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_inference_profiles_inference_profile_summary.dart';

/// Result data returned by getInferenceProfiles.
class const GetInferenceProfilesResult({
  /// List of inference profile summary objects. See `inferenceProfileSummaries` Block.
  final List<GetInferenceProfilesInferenceProfileSummary>?
  inferenceProfileSummaries,
  final String? region,

  /// Type of the inference profile. `SYSTEM_DEFINED` means that the inference profile is defined by Amazon Bedrock. `APPLICATION` means the inference profile was created by a user.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceProfileSummaries': ?switch (inferenceProfileSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInferenceProfilesInferenceProfileSummary,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferenceProfileSummaries: pulumi.decodeOptional(
        map['inferenceProfileSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInferenceProfilesInferenceProfileSummary.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
