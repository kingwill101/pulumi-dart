// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The activation properties of the connected registry.
class const ActivationPropertiesResponse({
  /// The activation status of the connected registry.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(status: pulumi.decodeInput(map['status'], pulumi.decodeString));
  }
}
