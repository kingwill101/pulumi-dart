// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressGatewayServicePrimaryContainerSecret({
  /// Name of the secret.
  required final pulumi.Input<String> name,

  /// ARN of the AWS Secrets Manager secret or AWS Systems Manager parameter containing the secret value.
  required final pulumi.Input<String> valueFrom,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'valueFrom': valueFrom};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      valueFrom: pulumi.decodeInput(map['valueFrom'], pulumi.decodeString),
    );
  }
}
