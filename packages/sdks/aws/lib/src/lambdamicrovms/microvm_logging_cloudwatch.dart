// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MicrovmLoggingCloudwatch({
  /// Name of the CloudWatch Logs log group to send logs to.
  final pulumi.Input<String?>? logGroup,

  /// Name of the CloudWatch Logs log stream within the log group.
  final pulumi.Input<String?>? logStream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroup': ?logGroup, 'logStream': ?logStream};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroup: pulumi.decodeOptionalInput(
        map['logGroup'],
        pulumi.decodeString,
      ),
      logStream: pulumi.decodeOptionalInput(
        map['logStream'],
        pulumi.decodeString,
      ),
    );
  }
}
