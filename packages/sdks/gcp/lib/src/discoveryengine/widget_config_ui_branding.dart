// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget_config_ui_branding_logo.dart';

class const WidgetConfigUiBranding({
  /// Logo image.
  /// Structure is documented below.
  final pulumi.Input<WidgetConfigUiBrandingLogo?>? logo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logo':
          ?pulumi.Input.mapOptionalInputValue<
            WidgetConfigUiBrandingLogo,
            Map<String, dynamic>
          >(logo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logo: pulumi.decodeOptionalObjectInput(
        map['logo'],
        WidgetConfigUiBrandingLogo.fromMap,
      ),
    );
  }
}
