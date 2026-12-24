// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A field of an index.
class const GoogleFirestoreAdminV1beta1IndexFieldResponse({
  /// The path of the field. Must match the field path specification described by google.firestore.v1beta1.Document.fields. Special field path `__name__` may be used by itself or at the end of a path. `__type__` may be used only at the end of path.
  required final pulumi.Input<String> fieldPath,

  /// The field's mode.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fieldPath': fieldPath, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldPath: pulumi.decodeInput(map['fieldPath'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
