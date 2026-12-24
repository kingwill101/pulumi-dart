// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecurityGatewayProxyProtocolConfigContextualHeaderDeviceInfo({
  /// The output type of the delegated device info. Possible values: ["PROTOBUF", "JSON", "NONE"]
  required final pulumi.Input<String> outputType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'outputType': outputType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputType: pulumi.decodeInput(map['outputType'], pulumi.decodeString),
    );
  }
}
