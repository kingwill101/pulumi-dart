// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_contactcenterinsights_v1_get_analysis_args_doc}
/// Arguments for getAnalysis.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_v1_get_analysis_args_doc}
class const GetAnalysisArgs({
  required final pulumi.Input<String> analysisId,
  required final pulumi.Input<String> conversationId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisId': analysisId,
      'conversationId': conversationId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisId: pulumi.decodeInput(map['analysisId'], pulumi.decodeString),
      conversationId: pulumi.decodeInput(
        map['conversationId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
