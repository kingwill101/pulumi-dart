// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInsightsAnalysisAlternatePathHint({
  /// ARN of the component.
  final pulumi.Input<String?>? componentArn,

  /// The ID of the component.
  final pulumi.Input<String?>? componentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentArn': ?componentArn,
      'componentId': ?componentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentArn: pulumi.decodeOptionalInput(
        map['componentArn'],
        pulumi.decodeString,
      ),
      componentId: pulumi.decodeOptionalInput(
        map['componentId'],
        pulumi.decodeString,
      ),
    );
  }
}
