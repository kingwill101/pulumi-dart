// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Detail settings for Dev Tool Portal feature
class DevToolPortalFeatureDetail {
  /// State of the plugin
  final pulumi.Input<dynamic>? state;

  /// Creates a new [DevToolPortalFeatureDetail].
  /// [state] State of the plugin
  new({pulumi.Input<dynamic>? state})
    : state = state ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
