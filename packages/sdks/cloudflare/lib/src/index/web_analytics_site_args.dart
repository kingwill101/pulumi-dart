// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_web_analytics_site_web_analytics_site_args_doc}
/// The set of arguments for WebAnalyticsSite.
/// {@endtemplate}
/// {@macro pulumi_index_web_analytics_site_web_analytics_site_args_doc}
class const WebAnalyticsSiteArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// If enabled, the JavaScript snippet is automatically injected for orange-clouded sites.
  final pulumi.Input<bool?>? autoInstall,

  /// Enables or disables RUM. This option can be used only when autoInstall is set to true.
  final pulumi.Input<bool?>? enabled,

  /// The hostname to use for gray-clouded sites.
  final pulumi.Input<String?>? host,

  /// If enabled, the JavaScript snippet will not be injected for visitors from the EU.
  final pulumi.Input<bool?>? lite,

  /// The zone identifier.
  final pulumi.Input<String?>? zoneTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'autoInstall': ?autoInstall,
      'enabled': ?enabled,
      'host': ?host,
      'lite': ?lite,
      'zoneTag': ?zoneTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      autoInstall: pulumi.decodeOptionalInput(
        map['autoInstall'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      lite: pulumi.decodeOptionalInput(map['lite'], pulumi.decodeBool),
      zoneTag: pulumi.decodeOptionalInput(map['zoneTag'], pulumi.decodeString),
    );
  }
}
