// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointClientConnectOption({
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> lambdaFunctionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'lambdaFunctionArn': lambdaFunctionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      lambdaFunctionArn: pulumi.decodeInput(
        map['lambdaFunctionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
