// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclLoggingConfigurationLoggingFilterFilterConditionLabelNameCondition({
  /// Name of the label that a log record must contain in order to meet the condition. It must be a [fully qualified label name](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-label-requirements.html#waf-rule-label-syntax), which includes a prefix, optional namespaces, and the label name itself. The prefix identifies the rule group or web ACL context of the rule that added the label.
  required final pulumi.Input<String> labelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelName': labelName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelName: pulumi.decodeInput(map['labelName'], pulumi.decodeString),
    );
  }
}
