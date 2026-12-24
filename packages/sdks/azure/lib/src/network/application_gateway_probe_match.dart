// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayProbeMatch({
  /// A snippet from the Response Body which must be present in the Response.
  final pulumi.Input<String?>? body,

  /// A list of allowed status codes for this Health Probe.
  required final pulumi.Input<List<String>> statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'body': ?body, 'statusCodes': statusCodes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      statusCodes: pulumi.decodeInput(
        map['statusCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
