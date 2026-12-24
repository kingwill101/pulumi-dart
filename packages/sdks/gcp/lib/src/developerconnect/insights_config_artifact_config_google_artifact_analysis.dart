// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsConfigArtifactConfigGoogleArtifactAnalysis({
  /// The project id of the project where the provenance is stored.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectId': projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
