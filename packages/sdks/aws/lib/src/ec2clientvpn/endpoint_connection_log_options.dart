// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConnectionLogOptions({
  /// The name of the CloudWatch Logs log group.
  final pulumi.Input<String?>? cloudwatchLogGroup,

  /// The name of the CloudWatch Logs log stream to which the connection data is published.
  final pulumi.Input<String?>? cloudwatchLogStream,

  /// Indicates whether connection logging is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogGroup': ?cloudwatchLogGroup,
      'cloudwatchLogStream': ?cloudwatchLogStream,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogGroup: pulumi.decodeOptionalInput(
        map['cloudwatchLogGroup'],
        pulumi.decodeString,
      ),
      cloudwatchLogStream: pulumi.decodeOptionalInput(
        map['cloudwatchLogStream'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
