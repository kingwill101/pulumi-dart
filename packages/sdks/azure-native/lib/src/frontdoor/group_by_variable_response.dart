// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the variables available to group the rate limit requests
class const GroupByVariableResponse({
  /// Describes the supported variable for group by
  required final pulumi.Input<String> variableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'variableName': variableName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variableName: pulumi.decodeInput(
        map['variableName'],
        pulumi.decodeString,
      ),
    );
  }
}
