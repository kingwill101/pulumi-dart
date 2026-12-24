// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Server endpoint recall error object
class const ServerEndpointRecallErrorResponse({
  /// Count of occurences of the error
  required final pulumi.Input<double> count,

  /// Error code (HResult)
  required final pulumi.Input<int> errorCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'errorCode': errorCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeNumber),
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeInt),
    );
  }
}
