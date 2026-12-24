// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_plugin_custom_plugin.dart';

class const ConnectorPlugin({
  /// Details about a custom plugin. See `customPlugin` Block for details.
  required final pulumi.Input<ConnectorPluginCustomPlugin> customPlugin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPlugin':
          pulumi.Input.mapInputValue<
            ConnectorPluginCustomPlugin,
            Map<String, dynamic>
          >(customPlugin, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPlugin: pulumi.decodeObjectInput(
        map['customPlugin'],
        ConnectorPluginCustomPlugin.fromMap,
      ),
    );
  }
}
