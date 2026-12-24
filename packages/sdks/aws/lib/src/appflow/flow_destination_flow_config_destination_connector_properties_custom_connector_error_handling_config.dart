// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDestinationFlowConfigDestinationConnectorPropertiesCustomConnectorErrorHandlingConfig({
  final pulumi.Input<String?>? bucketName,
  final pulumi.Input<String?>? bucketPrefix,

  /// Whether to fail the flow after the first instance of a failure when attempting to place data in the destination.
  final pulumi.Input<bool?>? failOnFirstDestinationError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'bucketPrefix': ?bucketPrefix,
      'failOnFirstDestinationError': ?failOnFirstDestinationError,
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
      failOnFirstDestinationError: pulumi.decodeOptionalInput(
        map['failOnFirstDestinationError'],
        pulumi.decodeBool,
      ),
    );
  }
}
