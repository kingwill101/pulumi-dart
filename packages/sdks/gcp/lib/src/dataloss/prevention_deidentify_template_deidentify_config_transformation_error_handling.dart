// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDeidentifyTemplateDeidentifyConfigTransformationErrorHandling({
  /// Ignore errors
  final pulumi.Input<Map<String, dynamic>?>? leaveUntransformed,

  /// Throw an error
  final pulumi.Input<Map<String, dynamic>?>? throwError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'leaveUntransformed': ?leaveUntransformed,
      'throwError': ?throwError,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      leaveUntransformed: pulumi.decodeOptionalInput(
        map['leaveUntransformed'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      throwError: pulumi.decodeOptionalInput(
        map['throwError'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
