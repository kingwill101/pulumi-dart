// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerDefaultActionFixedResponse({
  /// Custom HTTP status code to return.
  required final pulumi.Input<int> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'statusCode': statusCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
    );
  }
}
