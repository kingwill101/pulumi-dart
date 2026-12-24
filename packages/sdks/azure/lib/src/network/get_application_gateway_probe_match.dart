// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayProbeMatch({
  /// A snippet from the Response Body which must be present in the Response.
  required final pulumi.Input<String> body,

  /// Status code of the application gateway custom error.
  required final pulumi.Input<List<String>> statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'body': body, 'statusCodes': statusCodes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeInput(map['body'], pulumi.decodeString),
      statusCodes: pulumi.decodeInput(
        map['statusCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
