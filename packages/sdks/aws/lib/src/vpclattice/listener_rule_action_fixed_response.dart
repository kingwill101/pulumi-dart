import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerRuleActionFixedResponse({
  /// HTTP response code.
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
