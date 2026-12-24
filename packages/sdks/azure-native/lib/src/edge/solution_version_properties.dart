// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Solution Version Properties
class const SolutionVersionProperties({
  /// App components spec
  required final pulumi.Input<dynamic> specification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'specification': specification};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specification: pulumi.decodeInput(map['specification'], (value) => value),
    );
  }
}
