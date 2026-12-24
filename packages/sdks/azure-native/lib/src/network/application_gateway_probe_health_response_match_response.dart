// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application gateway probe health response match.
class const ApplicationGatewayProbeHealthResponseMatchResponse({
  /// Body that must be contained in the health response. Default value is empty.
  final pulumi.Input<String?>? body,

  /// Allowed ranges of healthy status codes. Default range of healthy status codes is 200-399.
  final pulumi.Input<List<String>?>? statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'body': ?body, 'statusCodes': ?statusCodes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      statusCodes: pulumi.decodeOptionalInput(
        map['statusCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
