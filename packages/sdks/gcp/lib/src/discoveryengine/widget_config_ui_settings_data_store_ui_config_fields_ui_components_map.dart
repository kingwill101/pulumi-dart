// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WidgetConfigUiSettingsDataStoreUiConfigFieldsUiComponentsMap({
  /// Each value may be one of: `MOBILE`, `DESKTOP`.
  final pulumi.Input<List<String>?>? deviceVisibilities,

  /// The template to customize how the field is displayed.
  /// An example value would be a string that looks like: "Price: {value}".
  final pulumi.Input<String?>? displayTemplate,

  /// Registered field name. The format is `field.abc`.
  required final pulumi.Input<String> field,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> uiComponent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceVisibilities': ?deviceVisibilities,
      'displayTemplate': ?displayTemplate,
      'field': field,
      'uiComponent': uiComponent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceVisibilities: pulumi.decodeOptionalInput(
        map['deviceVisibilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayTemplate: pulumi.decodeOptionalInput(
        map['displayTemplate'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      uiComponent: pulumi.decodeInput(map['uiComponent'], pulumi.decodeString),
    );
  }
}
