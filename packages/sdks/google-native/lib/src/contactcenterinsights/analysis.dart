import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_args.dart';
import 'google_cloud_contactcenterinsights_v1_analysis_result_response.dart';
import 'google_cloud_contactcenterinsights_v1_annotator_selector_response.dart';

/// Creates an analysis. The long running operation is done when the analysis has completed.
class Analysis extends pulumi.CustomResource {
  /// The result of the analysis, which is populated when the analysis finishes.
  late final pulumi.Output<
    GoogleCloudContactcenterinsightsV1AnalysisResultResponse
  >
  analysisResult;

  /// To select the annotators to run and the phrase matchers to use (if any). If not specified, all annotators will be run.
  late final pulumi.Output<
    GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse
  >
  annotatorSelector;
  late final pulumi.Output<String> conversationId;

  /// The time at which the analysis was created, which occurs when the long-running operation completes.
  late final pulumi.Output<String> createTime;
  late final pulumi.Output<String> location;

  /// Immutable. The resource name of the analysis. Format: projects/{project}/locations/{location}/conversations/{conversation}/analyses/{analysis}
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// The time at which the analysis was requested.
  late final pulumi.Output<String> requestTime;

  /// Creates a new [Analysis].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Analysis]. {@macro pulumi_contactcenterinsights_v1_analysis_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Analysis(
    String name, {
    AnalysisArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:contactcenterinsights/v1:Analysis',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['conversationId', 'location', 'project'],
         ).merge(options),
       ) {
    analysisResult =
        registerOutput<
          GoogleCloudContactcenterinsightsV1AnalysisResultResponse
        >(
          'analysisResult',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudContactcenterinsightsV1AnalysisResultResponse.fromMap,
          ),
        );
    annotatorSelector =
        registerOutput<
          GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse
        >(
          'annotatorSelector',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse.fromMap,
          ),
        );
    conversationId = registerOutput<String>('conversationId');
    createTime = registerOutput<String>('createTime');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    requestTime = registerOutput<String>('requestTime');
  }

  /// Creates a typed reference to an existing [Analysis] resource.
  Analysis.reference(String urn)
    : super(
        'google-native:contactcenterinsights/v1:Analysis',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    analysisResult =
        registerOutput<
          GoogleCloudContactcenterinsightsV1AnalysisResultResponse
        >(
          'analysisResult',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudContactcenterinsightsV1AnalysisResultResponse.fromMap,
          ),
        );
    annotatorSelector =
        registerOutput<
          GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse
        >(
          'annotatorSelector',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse.fromMap,
          ),
        );
    conversationId = registerOutput<String>('conversationId');
    createTime = registerOutput<String>('createTime');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    requestTime = registerOutput<String>('requestTime');
  }
}
