// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope of the assessment.
class const ScopeResponse({
  /// The ARG query.
  final pulumi.Input<String?>? azureResourceGraphQuery,

  /// The scope type
  final pulumi.Input<String?>? scopeType,

  /// The server group arm id.
  final pulumi.Input<String?>? serverGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceGraphQuery': ?azureResourceGraphQuery,
      'scopeType': ?scopeType,
      'serverGroupId': ?serverGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceGraphQuery: pulumi.decodeOptionalInput(
        map['azureResourceGraphQuery'],
        pulumi.decodeString,
      ),
      scopeType: pulumi.decodeOptionalInput(
        map['scopeType'],
        pulumi.decodeString,
      ),
      serverGroupId: pulumi.decodeOptionalInput(
        map['serverGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
