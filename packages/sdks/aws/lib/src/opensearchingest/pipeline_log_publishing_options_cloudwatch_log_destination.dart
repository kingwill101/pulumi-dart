// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineLogPublishingOptionsCloudwatchLogDestination({
  /// Name of the CloudWatch Logs group to send pipeline logs to. You can specify an existing log group or create a new one. For example, /aws/OpenSearchService/IngestionService/my-pipeline.
  required final pulumi.Input<String> logGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroup': logGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroup: pulumi.decodeInput(map['logGroup'], pulumi.decodeString),
    );
  }
}
