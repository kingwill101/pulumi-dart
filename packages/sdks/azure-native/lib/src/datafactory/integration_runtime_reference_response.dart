// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Integration runtime reference type.
class const IntegrationRuntimeReferenceResponse({
  /// Arguments for integration runtime.
  final pulumi.Input<dynamic>? parameters,

  /// Reference integration runtime name.
  required final pulumi.Input<String> referenceName,

  /// Type of integration runtime.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': ?parameters,
      'referenceName': referenceName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => value,
      ),
      referenceName: pulumi.decodeInput(
        map['referenceName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
