// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MediaInsightsPipelineConfigurationElementS3RecordingSinkConfiguration({
  /// S3 URI to deliver recordings.
  final pulumi.Input<String?>? destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destination': ?destination};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
    );
  }
}
