// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Detail settings for Dev Tool Portal feature
class DevToolPortalFeatureDetailResponse {
  /// Route path to visit the plugin
  final pulumi.Input<String> route;

  /// State of the plugin
  final pulumi.Input<String?>? state;

  /// Creates a new [DevToolPortalFeatureDetailResponse].
  /// [route] Route path to visit the plugin
  /// [state] State of the plugin
  new({required this.route, pulumi.Input<String?>? state})
    : state = state ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'route': route, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      route: pulumi.decodeInput(map['route'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
