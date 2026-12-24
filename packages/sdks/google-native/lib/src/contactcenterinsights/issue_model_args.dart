// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_issue_model_input_data_config.dart';
import 'issue_model_model_type.dart';

/// {@template pulumi_contactcenterinsights_v1_issue_model_args_doc}
/// The set of arguments for IssueModel.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_v1_issue_model_args_doc}
class const IssueModelArgs({
  /// The representative name for the issue model.
  final pulumi.Input<String?>? displayName,

  /// Configs for the input data that used to create the issue model.
  final pulumi.Input<
    GoogleCloudContactcenterinsightsV1IssueModelInputDataConfig?
  >?
  inputDataConfig,

  /// Language of the model.
  final pulumi.Input<String?>? languageCode,
  final pulumi.Input<String?>? location,

  /// Type of the model.
  final pulumi.Input<IssueModelModelType?>? modelType,

  /// Immutable. The resource name of the issue model. Format: projects/{project}/locations/{location}/issueModels/{issue_model}
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'inputDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContactcenterinsightsV1IssueModelInputDataConfig,
            Map<String, dynamic>
          >(inputDataConfig, (value) => value.toMap()),
      'languageCode': ?languageCode,
      'location': ?location,
      'modelType':
          ?pulumi.Input.mapOptionalInputValue<IssueModelModelType, String>(
            modelType,
            (value) => value.wireValue,
          ),
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      inputDataConfig: pulumi.decodeOptionalObjectInput(
        map['inputDataConfig'],
        GoogleCloudContactcenterinsightsV1IssueModelInputDataConfig.fromMap,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      modelType: pulumi.decodeEnumOptionalInput(
        map['modelType'],
        IssueModelModelType.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
