// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntitlementRequesterJustificationConfig({
  /// The justification is not mandatory but can be provided in any of the supported formats.
  final pulumi.Input<Map<String, dynamic>?>? notMandatory,

  /// The requester has to provide a justification in the form of free flowing text.
  final pulumi.Input<Map<String, dynamic>?>? unstructured,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notMandatory': ?notMandatory,
      'unstructured': ?unstructured,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notMandatory: pulumi.decodeOptionalInput(
        map['notMandatory'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      unstructured: pulumi.decodeOptionalInput(
        map['unstructured'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
