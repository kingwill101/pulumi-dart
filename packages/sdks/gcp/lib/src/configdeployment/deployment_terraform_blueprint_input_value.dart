// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentTerraformBlueprintInputValue({
  /// The value of the variable.
  required final pulumi.Input<String> inputValue,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> variableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputValue': inputValue,
      'variableName': variableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputValue: pulumi.decodeInput(map['inputValue'], pulumi.decodeString),
      variableName: pulumi.decodeInput(
        map['variableName'],
        pulumi.decodeString,
      ),
    );
  }
}
