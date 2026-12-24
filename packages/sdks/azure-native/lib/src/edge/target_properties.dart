// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Target Properties
class const TargetProperties({
  /// List of capabilities
  required final pulumi.Input<List<String>> capabilities,

  /// ArmId of Context
  required final pulumi.Input<String> contextId,

  /// Description of target
  required final pulumi.Input<String> description,

  /// Display name of target
  required final pulumi.Input<String> displayName,

  /// Hierarchy Level
  required final pulumi.Input<String> hierarchyLevel,

  /// Scope of the target resource
  final pulumi.Input<String?>? solutionScope,

  /// State of resource
  final pulumi.Input<dynamic>? state,

  /// target spec
  required final pulumi.Input<dynamic> targetSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': capabilities,
      'contextId': contextId,
      'description': description,
      'displayName': displayName,
      'hierarchyLevel': hierarchyLevel,
      'solutionScope': ?solutionScope,
      'state': ?state,
      'targetSpecification': targetSpecification,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contextId: pulumi.decodeInput(map['contextId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      hierarchyLevel: pulumi.decodeInput(
        map['hierarchyLevel'],
        pulumi.decodeString,
      ),
      solutionScope: pulumi.decodeOptionalInput(
        map['solutionScope'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      targetSpecification: pulumi.decodeInput(
        map['targetSpecification'],
        (value) => value,
      ),
    );
  }
}
