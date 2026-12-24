// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Execution policy for an activity that supports secure input and output.
class const SecureInputOutputPolicyResponse({
  /// When set to true, Input from activity is considered as secure and will not be logged to monitoring.
  final pulumi.Input<bool?>? secureInput,

  /// When set to true, Output from activity is considered as secure and will not be logged to monitoring.
  final pulumi.Input<bool?>? secureOutput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secureInput': ?secureInput,
      'secureOutput': ?secureOutput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secureInput: pulumi.decodeOptionalInput(
        map['secureInput'],
        pulumi.decodeBool,
      ),
      secureOutput: pulumi.decodeOptionalInput(
        map['secureOutput'],
        pulumi.decodeBool,
      ),
    );
  }
}
