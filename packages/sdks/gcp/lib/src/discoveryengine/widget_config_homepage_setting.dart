// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget_config_homepage_setting_shortcut.dart';

class const WidgetConfigHomepageSetting({
  /// The shortcuts to display on the homepage.
  /// Structure is documented below.
  final pulumi.Input<List<WidgetConfigHomepageSettingShortcut>?>? shortcuts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shortcuts':
          ?pulumi.Input.mapOptionalInputValue<
            List<WidgetConfigHomepageSettingShortcut>,
            List<Map<String, dynamic>>
          >(
            shortcuts,
            (value) =>
                pulumi.Input.encodeList<
                  WidgetConfigHomepageSettingShortcut,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shortcuts: pulumi.decodeOptionalInput(
        map['shortcuts'],
        (value) => pulumi.decodeObjectList(
          value,
          WidgetConfigHomepageSettingShortcut.fromMap,
        ),
      ),
    );
  }
}
