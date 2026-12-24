// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_annotator_selector.dart';

/// {@template pulumi_contactcenterinsights_v1_analysis_args_doc}
/// The set of arguments for Analysis.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_v1_analysis_args_doc}
class const AnalysisArgs({
  /// To select the annotators to run and the phrase matchers to use (if any). If not specified, all annotators will be run.
  final pulumi.Input<GoogleCloudContactcenterinsightsV1AnnotatorSelector?>?
  annotatorSelector,
  required final pulumi.Input<String> conversationId,
  final pulumi.Input<String?>? location,

  /// Immutable. The resource name of the analysis. Format: projects/{project}/locations/{location}/conversations/{conversation}/analyses/{analysis}
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotatorSelector':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContactcenterinsightsV1AnnotatorSelector,
            Map<String, dynamic>
          >(annotatorSelector, (value) => value.toMap()),
      'conversationId': conversationId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotatorSelector: pulumi.decodeOptionalObjectInput(
        map['annotatorSelector'],
        GoogleCloudContactcenterinsightsV1AnnotatorSelector.fromMap,
      ),
      conversationId: pulumi.decodeInput(
        map['conversationId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
