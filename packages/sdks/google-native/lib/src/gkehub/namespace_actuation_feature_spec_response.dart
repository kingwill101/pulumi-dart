// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An empty spec for actuation feature. This is required since Feature proto requires a spec.
class const NamespaceActuationFeatureSpecResponse({
  /// actuation_mode controls the behavior of the controller
  required final pulumi.Input<String> actuationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actuationMode': actuationMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actuationMode: pulumi.decodeInput(
        map['actuationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
