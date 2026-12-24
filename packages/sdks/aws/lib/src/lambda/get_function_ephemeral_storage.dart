// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionEphemeralStorage({
  /// Size of the Lambda function ephemeral storage (`/tmp`) in MB.
  required final pulumi.Input<int> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(size: pulumi.decodeInput(map['size'], pulumi.decodeInt));
  }
}
