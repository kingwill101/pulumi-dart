// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFleetStatus({
  /// Additional information about a compute fleet.
  required final pulumi.Input<String> context,

  /// Message associated with the status of a compute fleet.
  required final pulumi.Input<String> message,

  /// Status code of the compute fleet.
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': context,
      'message': message,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeInput(map['context'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}
