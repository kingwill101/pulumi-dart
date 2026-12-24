// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_firestore_admin_v1beta1_index_field_mode.dart';

/// A field of an index.
class const GoogleFirestoreAdminV1beta1IndexField({
  /// The path of the field. Must match the field path specification described by google.firestore.v1beta1.Document.fields. Special field path `__name__` may be used by itself or at the end of a path. `__type__` may be used only at the end of path.
  final pulumi.Input<String?>? fieldPath,

  /// The field's mode.
  final pulumi.Input<GoogleFirestoreAdminV1beta1IndexFieldMode?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldPath': ?fieldPath,
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleFirestoreAdminV1beta1IndexFieldMode,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldPath: pulumi.decodeOptionalInput(
        map['fieldPath'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        GoogleFirestoreAdminV1beta1IndexFieldMode.fromValue,
      ),
    );
  }
}
