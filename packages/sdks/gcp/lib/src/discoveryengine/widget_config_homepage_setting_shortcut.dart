// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget_config_homepage_setting_shortcut_icon.dart';

class const WidgetConfigHomepageSettingShortcut({
  /// Destination URL of shortcut.
  final pulumi.Input<String?>? destinationUri,

  /// Icon URL of shortcut.
  /// Structure is documented below.
  final pulumi.Input<WidgetConfigHomepageSettingShortcutIcon?>? icon,

  /// Title of the shortcut.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationUri': ?destinationUri,
      'icon':
          ?pulumi.Input.mapOptionalInputValue<
            WidgetConfigHomepageSettingShortcutIcon,
            Map<String, dynamic>
          >(icon, (value) => value.toMap()),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationUri: pulumi.decodeOptionalInput(
        map['destinationUri'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptionalObjectInput(
        map['icon'],
        WidgetConfigHomepageSettingShortcutIcon.fromMap,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
