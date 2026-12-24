// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Task Properties class.
class const TaskProperties({
  /// Task Description
  final pulumi.Input<String?>? description,

  /// Task Dislay Name
  required final pulumi.Input<String> displayName,

  /// Task Scope
  required final pulumi.Input<dynamic> scope,

  /// associated Wave Id
  required final pulumi.Input<String> scopeId,

  /// Task Stage
  final pulumi.Input<String?>? stage,

  /// Task Status
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'scope': scope,
      'scopeId': scopeId,
      'stage': ?stage,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], (value) => value),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
      stage: pulumi.decodeOptionalInput(map['stage'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
