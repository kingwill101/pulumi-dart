// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContinuousDeploymentPolicyTrafficConfigSingleHeaderConfig({
  /// Request header name to send to the staging distribution. The header must contain the prefix `aws-cf-cd-`.
  required final pulumi.Input<String> header,

  /// Request header value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'header': header, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeInput(map['header'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
