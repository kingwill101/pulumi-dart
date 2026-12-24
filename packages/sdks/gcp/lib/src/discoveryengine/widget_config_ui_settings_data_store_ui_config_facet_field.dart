// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WidgetConfigUiSettingsDataStoreUiConfigFacetField({
  /// The field name that end users will see.
  final pulumi.Input<String?>? displayName,

  /// Registered field name. The format is `field.abc`.
  required final pulumi.Input<String> field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'displayName': ?displayName, 'field': field};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
    );
  }
}
