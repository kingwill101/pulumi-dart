// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProvisioningTemplatePreProvisioningHook({
  /// The version of the payload that was sent to the target function. The only valid (and the default) payload version is `"2020-04-01"`.
  final pulumi.Input<String?>? payloadVersion,

  /// The ARN of the target function.
  required final pulumi.Input<String> targetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'payloadVersion': ?payloadVersion,
      'targetArn': targetArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      payloadVersion: pulumi.decodeOptionalInput(
        map['payloadVersion'],
        pulumi.decodeString,
      ),
      targetArn: pulumi.decodeInput(map['targetArn'], pulumi.decodeString),
    );
  }
}
