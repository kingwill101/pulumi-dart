// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Linked service reference type.
class const LinkedServiceReferenceResponse({
  /// Arguments for LinkedService.
  final pulumi.Input<dynamic>? parameters,

  /// Reference LinkedService name.
  required final pulumi.Input<String> referenceName,

  /// Linked service reference type.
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
