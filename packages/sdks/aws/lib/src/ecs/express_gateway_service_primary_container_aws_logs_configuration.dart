// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressGatewayServicePrimaryContainerAwsLogsConfiguration({
  /// CloudWatch log group name.
  required final pulumi.Input<String> logGroup,

  /// Prefix for log stream names. If not specified, a default prefix will be used.
  required final pulumi.Input<String> logStreamPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroup': logGroup,
      'logStreamPrefix': logStreamPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroup: pulumi.decodeInput(map['logGroup'], pulumi.decodeString),
      logStreamPrefix: pulumi.decodeInput(
        map['logStreamPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
