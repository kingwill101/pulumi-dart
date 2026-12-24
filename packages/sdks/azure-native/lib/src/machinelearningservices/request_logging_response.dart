// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RequestLoggingResponse({
  /// For payload logging, we only collect payload by default. If customers also want to collect the specified headers, they can set them in captureHeaders so that backend will collect those headers along with payload.
  final pulumi.Input<List<String>?>? captureHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'captureHeaders': ?captureHeaders};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captureHeaders: pulumi.decodeOptionalInput(
        map['captureHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
