// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageVersionLoggingCloudwatch({
  /// Name of the CloudWatch Logs log group.
  required final pulumi.Input<String> logGroup,

  /// Name of the CloudWatch Logs log stream.
  required final pulumi.Input<String> logStream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroup': logGroup, 'logStream': logStream};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroup: pulumi.decodeInput(map['logGroup'], pulumi.decodeString),
      logStream: pulumi.decodeInput(map['logStream'], pulumi.decodeString),
    );
  }
}
