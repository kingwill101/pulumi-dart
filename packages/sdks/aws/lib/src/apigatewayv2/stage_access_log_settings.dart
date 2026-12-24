// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StageAccessLogSettings({
  /// ARN of the CloudWatch Logs log group to receive access logs. Any trailing `:*` is trimmed from the ARN.
  required final pulumi.Input<String> destinationArn,

  /// Single line [format](https://docs.aws.amazon.com/apigateway/latest/developerguide/set-up-logging.html#apigateway-cloudwatch-log-formats) of the access logs of data. Refer to log settings for [HTTP](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-logging-variables.html) or [Websocket](https://docs.aws.amazon.com/apigateway/latest/developerguide/websocket-api-logging.html).
  required final pulumi.Input<String> format,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationArn': destinationArn,
      'format': format,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationArn: pulumi.decodeInput(
        map['destinationArn'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
    );
  }
}
