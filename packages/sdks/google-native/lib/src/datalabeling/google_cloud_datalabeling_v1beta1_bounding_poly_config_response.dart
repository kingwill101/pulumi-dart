// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Config for image bounding poly (and bounding box) human labeling task.
class const GoogleCloudDatalabelingV1beta1BoundingPolyConfigResponse({
  /// Annotation spec set resource name.
  required final pulumi.Input<String> annotationSpecSet,

  /// Optional. Instruction message showed on contributors UI.
  required final pulumi.Input<String> instructionMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSpecSet': annotationSpecSet,
      'instructionMessage': instructionMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSpecSet: pulumi.decodeInput(
        map['annotationSpecSet'],
        pulumi.decodeString,
      ),
      instructionMessage: pulumi.decodeInput(
        map['instructionMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
