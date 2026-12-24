// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEntitlementRequesterJustificationConfig({
  /// The justification is not mandatory but can be provided in any of the supported formats.
  required final pulumi.Input<List<Map<String, dynamic>>> notMandatories,

  /// The requester has to provide a justification in the form of free flowing text.
  required final pulumi.Input<List<Map<String, dynamic>>> unstructureds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notMandatories': notMandatories,
      'unstructureds': unstructureds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notMandatories: pulumi.decodeInput(
        map['notMandatories'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      unstructureds: pulumi.decodeInput(
        map['unstructureds'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
    );
  }
}
