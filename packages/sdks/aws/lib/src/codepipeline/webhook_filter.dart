// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebhookFilter({
  /// The [JSON path](https://github.com/json-path/JsonPath) to filter on.
  required final pulumi.Input<String> jsonPath,

  /// The value to match on (e.g., `refs/heads/{Branch}`). See [AWS docs](https://docs.aws.amazon.com/codepipeline/latest/APIReference/API_WebhookFilterRule.html) for details.
  required final pulumi.Input<String> matchEquals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jsonPath': jsonPath, 'matchEquals': matchEquals};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonPath: pulumi.decodeInput(map['jsonPath'], pulumi.decodeString),
      matchEquals: pulumi.decodeInput(map['matchEquals'], pulumi.decodeString),
    );
  }
}
