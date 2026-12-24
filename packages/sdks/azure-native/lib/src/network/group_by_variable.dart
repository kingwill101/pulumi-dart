// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Define user session group by clause variables.
class const GroupByVariable({
  /// User Session clause variable.
  required final pulumi.Input<dynamic> variableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'variableName': variableName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variableName: pulumi.decodeInput(map['variableName'], (value) => value),
    );
  }
}
