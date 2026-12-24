// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerDefaultActionFixedResponse({
  /// Custom HTTP status code to return, e.g. a 404 response code. See [Listeners](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html) in the AWS documentation for a list of supported codes.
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
