// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LabelingJobHumanTaskConfigUiConfig({
  /// ARN of the worker task template used to render the worker UI and tools for labeling job tasks.
  final pulumi.Input<String?>? humanTaskUiArn,

  /// S3 bucket location of the UI template, or worker task template.
  final pulumi.Input<String?>? uiTemplateS3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'humanTaskUiArn': ?humanTaskUiArn,
      'uiTemplateS3Uri': ?uiTemplateS3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      humanTaskUiArn: pulumi.decodeOptionalInput(
        map['humanTaskUiArn'],
        pulumi.decodeString,
      ),
      uiTemplateS3Uri: pulumi.decodeOptionalInput(
        map['uiTemplateS3Uri'],
        pulumi.decodeString,
      ),
    );
  }
}
