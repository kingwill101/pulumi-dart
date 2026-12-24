// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointClientConnectOptions({
  /// Indicates whether client connect options are enabled. The default is `false` (not enabled).
  final pulumi.Input<bool?>? enabled,

  /// ARN of the Lambda function used for connection authorization.
  final pulumi.Input<String?>? lambdaFunctionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'lambdaFunctionArn': ?lambdaFunctionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      lambdaFunctionArn: pulumi.decodeOptionalInput(
        map['lambdaFunctionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
