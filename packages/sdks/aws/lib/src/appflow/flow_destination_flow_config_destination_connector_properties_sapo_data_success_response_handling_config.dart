// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDestinationFlowConfigDestinationConnectorPropertiesSapoDataSuccessResponseHandlingConfig({
  final pulumi.Input<String?>? bucketName,
  final pulumi.Input<String?>? bucketPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'bucketPrefix': ?bucketPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
