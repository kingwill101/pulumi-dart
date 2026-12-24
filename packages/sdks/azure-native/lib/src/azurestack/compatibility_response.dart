// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Product compatibility
class const CompatibilityResponse({
  /// Full error message if any compatibility issues are found
  final pulumi.Input<String?>? description,

  /// Tells if product is compatible with current device
  final pulumi.Input<bool?>? isCompatible,

  /// List of all issues found
  final pulumi.Input<List<String>?>? issues,

  /// Short error message if any compatibility issues are found
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'isCompatible': ?isCompatible,
      'issues': ?issues,
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isCompatible: pulumi.decodeOptionalInput(
        map['isCompatible'],
        pulumi.decodeBool,
      ),
      issues: pulumi.decodeOptionalInput(
        map['issues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
