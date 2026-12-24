// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceLambdaConfig({
  /// ARN for the Lambda function.
  required final pulumi.Input<String> functionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'functionArn': functionArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionArn: pulumi.decodeInput(map['functionArn'], pulumi.decodeString),
    );
  }
}
