// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigIngestionRuleIntegrationSelector({
  /// Integration to which the rule applies. Possible values: ["DATAPROC", "LOOKER_CORE"]
  required final pulumi.Input<String> integration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'integration': integration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integration: pulumi.decodeInput(map['integration'], pulumi.decodeString),
    );
  }
}
