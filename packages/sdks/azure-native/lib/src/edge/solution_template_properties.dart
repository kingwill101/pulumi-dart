// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Solution Template Properties
class const SolutionTemplateProperties({
  /// List of capabilities
  required final pulumi.Input<List<String>> capabilities,

  /// Description of Solution template
  required final pulumi.Input<String> description,

  /// Flag to enable external validation
  final pulumi.Input<bool?>? enableExternalValidation,

  /// State of resource
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': capabilities,
      'description': description,
      'enableExternalValidation': ?enableExternalValidation,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enableExternalValidation: pulumi.decodeOptionalInput(
        map['enableExternalValidation'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
