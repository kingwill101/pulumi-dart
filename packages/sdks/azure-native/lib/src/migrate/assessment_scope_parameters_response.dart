// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data model of Assessment Scope Parameters.
class const AssessmentScopeParametersResponse({
  /// Gets or sets the server group id.
  final pulumi.Input<String?>? serverGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serverGroupId': ?serverGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverGroupId: pulumi.decodeOptionalInput(
        map['serverGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
