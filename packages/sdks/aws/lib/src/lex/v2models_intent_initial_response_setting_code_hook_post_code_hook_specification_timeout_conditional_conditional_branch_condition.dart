// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditionalConditionalBranchCondition({
  /// Expression string that is evaluated.
  required final pulumi.Input<String> expressionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expressionString': expressionString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressionString: pulumi.decodeInput(
        map['expressionString'],
        pulumi.decodeString,
      ),
    );
  }
}
