// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LabelingJobHumanTaskConfigAnnotationConsolidationConfig({
  /// ARN of a Lambda function that implements the logic for annotation consolidation and to process output data.
  required final pulumi.Input<String> annotationConsolidationLambdaArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationConsolidationLambdaArn': annotationConsolidationLambdaArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationConsolidationLambdaArn: pulumi.decodeInput(
        map['annotationConsolidationLambdaArn'],
        pulumi.decodeString,
      ),
    );
  }
}
