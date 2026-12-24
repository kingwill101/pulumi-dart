// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_issue_model_input_data_config_medium.dart';

/// Configs for the input data used to create the issue model.
class const GoogleCloudContactcenterinsightsV1IssueModelInputDataConfig({
  /// A filter to reduce the conversations used for training the model to a specific subset.
  final pulumi.Input<String?>? filter,

  /// Medium of conversations used in training data. This field is being deprecated. To specify the medium to be used in training a new issue model, set the `medium` field on `filter`.
  final pulumi.Input<
    GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigMedium?
  >?
  medium,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'medium':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigMedium,
            String
          >(medium, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      medium: pulumi.decodeEnumOptionalInput(
        map['medium'],
        GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigMedium
            .fromValue,
      ),
    );
  }
}
