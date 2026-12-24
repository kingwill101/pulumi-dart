// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget_config_access_settings.dart';
import 'widget_config_homepage_setting.dart';
import 'widget_config_ui_branding.dart';
import 'widget_config_ui_settings.dart';

/// {@template pulumi_discoveryengine_widget_config_widget_config_args_doc}
/// The set of arguments for WidgetConfig.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_widget_config_widget_config_args_doc}
class const WidgetConfigArgs({
  /// Describes widget access settings.
  /// Structure is documented below.
  final pulumi.Input<WidgetConfigAccessSettings?>? accessSettings,

  /// The collection ID.
  final pulumi.Input<String?>? collectionId,

  /// The engine ID.
  required final pulumi.Input<String> engineId,

  /// Describes the homepage setting of the widget. It includes all homepage related settings
  /// and configurations, such as shortcuts.
  /// Structure is documented below.
  final pulumi.Input<WidgetConfigHomepageSetting?>? homepageSetting,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Describes search widget UI branding settings, such as the widget title, logo,
  /// favicons, and colors.
  /// Structure is documented below.
  final pulumi.Input<WidgetConfigUiBranding?>? uiBranding,

  /// Describes general widget (or web app) UI settings as seen in the cloud console UI configuration page.
  /// Structure is documented below.
  final pulumi.Input<WidgetConfigUiSettings?>? uiSettings,

  /// The unique ID to use for the WidgetConfig. Currently only accepts "defaultSearchWidgetConfig".
  final pulumi.Input<String?>? widgetConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessSettings':
          ?pulumi.Input.mapOptionalInputValue<
            WidgetConfigAccessSettings,
            Map<String, dynamic>
          >(accessSettings, (value) => value.toMap()),
      'collectionId': ?collectionId,
      'engineId': engineId,
      'homepageSetting':
          ?pulumi.Input.mapOptionalInputValue<
            WidgetConfigHomepageSetting,
            Map<String, dynamic>
          >(homepageSetting, (value) => value.toMap()),
      'location': location,
      'project': ?project,
      'uiBranding':
          ?pulumi.Input.mapOptionalInputValue<
            WidgetConfigUiBranding,
            Map<String, dynamic>
          >(uiBranding, (value) => value.toMap()),
      'uiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            WidgetConfigUiSettings,
            Map<String, dynamic>
          >(uiSettings, (value) => value.toMap()),
      'widgetConfigId': ?widgetConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessSettings: pulumi.decodeOptionalObjectInput(
        map['accessSettings'],
        WidgetConfigAccessSettings.fromMap,
      ),
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      engineId: pulumi.decodeInput(map['engineId'], pulumi.decodeString),
      homepageSetting: pulumi.decodeOptionalObjectInput(
        map['homepageSetting'],
        WidgetConfigHomepageSetting.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      uiBranding: pulumi.decodeOptionalObjectInput(
        map['uiBranding'],
        WidgetConfigUiBranding.fromMap,
      ),
      uiSettings: pulumi.decodeOptionalObjectInput(
        map['uiSettings'],
        WidgetConfigUiSettings.fromMap,
      ),
      widgetConfigId: pulumi.decodeOptionalInput(
        map['widgetConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
