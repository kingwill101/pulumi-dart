// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceServiceConnectConfigurationLogConfigurationSecretOption({
  /// Name of the secret.
  required final pulumi.Input<String> name,

  /// Secret to expose to the container. The supported values are either the full ARN of the AWS Secrets Manager secret or the full ARN of the parameter in the SSM Parameter Store.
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
