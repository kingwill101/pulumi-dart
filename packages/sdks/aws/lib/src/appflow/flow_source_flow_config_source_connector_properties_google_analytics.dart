// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowSourceFlowConfigSourceConnectorPropertiesGoogleAnalytics({
  required final pulumi.Input<String> object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'object': object_};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
    );
  }
}
