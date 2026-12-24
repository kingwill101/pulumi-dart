// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'save_or_get_business_process_development_artifact_response_response.dart';

/// Result data returned by listApplicationBusinessProcessDevelopmentArtifacts.
class const ListApplicationBusinessProcessDevelopmentArtifactsResult({
  /// The list of the business process development artifact.
  final List<SaveOrGetBusinessProcessDevelopmentArtifactResponseResponse>?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SaveOrGetBusinessProcessDevelopmentArtifactResponseResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          SaveOrGetBusinessProcessDevelopmentArtifactResponseResponse.fromMap,
        ),
      ),
    );
  }
}
