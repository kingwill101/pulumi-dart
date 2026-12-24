// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for how human labeling task should be done.
class const GoogleCloudDatalabelingV1beta1HumanAnnotationConfigResponse({
  /// Optional. A human-readable description for AnnotatedDataset. The description can be up to 10000 characters long.
  required final pulumi.Input<String> annotatedDatasetDescription,

  /// A human-readable name for AnnotatedDataset defined by users. Maximum of 64 characters .
  required final pulumi.Input<String> annotatedDatasetDisplayName,

  /// Optional. If you want your own labeling contributors to manage and work on this labeling request, you can set these contributors here. We will give them access to the question types in crowdcompute. Note that these emails must be registered in crowdcompute worker UI: https://crowd-compute.appspot.com/
  required final pulumi.Input<List<String>> contributorEmails,

  /// Instruction resource name.
  required final pulumi.Input<String> instruction,

  /// Optional. A human-readable label used to logically group labeling tasks. This string must match the regular expression `[a-zA-Z\\d_-]{0,128}`.
  required final pulumi.Input<String> labelGroup,

  /// Optional. The Language of this question, as a [BCP-47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt). Default value is en-US. Only need to set this when task is language related. For example, French text classification.
  required final pulumi.Input<String> languageCode,

  /// Optional. Maximum duration for contributors to answer a question. Maximum is 3600 seconds. Default is 3600 seconds.
  required final pulumi.Input<String> questionDuration,

  /// Optional. Replication of questions. Each question will be sent to up to this number of contributors to label. Aggregated answers will be returned. Default is set to 1. For image related labeling, valid values are 1, 3, 5.
  required final pulumi.Input<int> replicaCount,

  /// Email of the user who started the labeling task and should be notified by email. If empty no notification will be sent.
  required final pulumi.Input<String> userEmailAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotatedDatasetDescription': annotatedDatasetDescription,
      'annotatedDatasetDisplayName': annotatedDatasetDisplayName,
      'contributorEmails': contributorEmails,
      'instruction': instruction,
      'labelGroup': labelGroup,
      'languageCode': languageCode,
      'questionDuration': questionDuration,
      'replicaCount': replicaCount,
      'userEmailAddress': userEmailAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotatedDatasetDescription: pulumi.decodeInput(
        map['annotatedDatasetDescription'],
        pulumi.decodeString,
      ),
      annotatedDatasetDisplayName: pulumi.decodeInput(
        map['annotatedDatasetDisplayName'],
        pulumi.decodeString,
      ),
      contributorEmails: pulumi.decodeInput(
        map['contributorEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instruction: pulumi.decodeInput(map['instruction'], pulumi.decodeString),
      labelGroup: pulumi.decodeInput(map['labelGroup'], pulumi.decodeString),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      questionDuration: pulumi.decodeInput(
        map['questionDuration'],
        pulumi.decodeString,
      ),
      replicaCount: pulumi.decodeInput(map['replicaCount'], pulumi.decodeInt),
      userEmailAddress: pulumi.decodeInput(
        map['userEmailAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
