// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointConnectionLogOption({
  required final pulumi.Input<String> cloudwatchLogGroup,
  required final pulumi.Input<String> cloudwatchLogStream,
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogGroup': cloudwatchLogGroup,
      'cloudwatchLogStream': cloudwatchLogStream,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogGroup: pulumi.decodeInput(
        map['cloudwatchLogGroup'],
        pulumi.decodeString,
      ),
      cloudwatchLogStream: pulumi.decodeInput(
        map['cloudwatchLogStream'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
