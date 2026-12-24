// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppTemplateAzureQueueScaleRuleAuthentication({
  /// The name of the Container App Secret to use for this Scale Rule Authentication.
  required final pulumi.Input<String> secretName,

  /// The Trigger Parameter name to use the supply the value retrieved from the `secretName`.
  required final pulumi.Input<String> triggerParameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretName': secretName,
      'triggerParameter': triggerParameter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      triggerParameter: pulumi.decodeInput(
        map['triggerParameter'],
        pulumi.decodeString,
      ),
    );
  }
}
