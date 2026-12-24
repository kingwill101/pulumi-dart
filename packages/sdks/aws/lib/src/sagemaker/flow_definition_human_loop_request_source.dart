// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDefinitionHumanLoopRequestSource({
  /// Specifies whether Amazon Rekognition or Amazon Textract are used as the integration source. Valid values are: `AWS/Rekognition/DetectModerationLabels/Image/V3` and `AWS/Textract/AnalyzeDocument/Forms/V1`.
  required final pulumi.Input<String> awsManagedHumanLoopRequestSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsManagedHumanLoopRequestSource': awsManagedHumanLoopRequestSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsManagedHumanLoopRequestSource: pulumi.decodeInput(
        map['awsManagedHumanLoopRequestSource'],
        pulumi.decodeString,
      ),
    );
  }
}
