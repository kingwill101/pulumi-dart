// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Plugin of Grafana
class const GrafanaPluginResponse({
  /// Grafana plugin id
  required final pulumi.Input<String> pluginId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pluginId': pluginId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pluginId: pulumi.decodeInput(map['pluginId'], pulumi.decodeString),
    );
  }
}
