// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceLoggingConfiguration({
  /// ARN of the CloudWatch log group to which the vended log data will be published. This log group must exist. The ARN must end with `:*`
  required final pulumi.Input<String> logGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroupArn': logGroupArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupArn: pulumi.decodeInput(map['logGroupArn'], pulumi.decodeString),
    );
  }
}
