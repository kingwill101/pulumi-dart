// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Execution policy for an execute pipeline activity.
class const ExecutePipelineActivityPolicyResponse({
  /// When set to true, Input from activity is considered as secure and will not be logged to monitoring.
  final pulumi.Input<bool?>? secureInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secureInput': ?secureInput};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secureInput: pulumi.decodeOptionalInput(
        map['secureInput'],
        pulumi.decodeBool,
      ),
    );
  }
}
