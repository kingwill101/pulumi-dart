// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addon_config_gateway_plugin_addon_config_gateway_plugin_config_apigee_opdk_config_environment_filter.dart';

class const AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeOpdkConfig({
  /// The filter to apply on the resources managed by the gateway plugin instance.
  /// Structure is documented below.
  final pulumi.Input<
    AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeOpdkConfigEnvironmentFilter?
  >?
  environmentFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentFilter':
          ?pulumi.Input.mapOptionalInputValue<
            AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeOpdkConfigEnvironmentFilter,
            Map<String, dynamic>
          >(environmentFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentFilter: pulumi.decodeOptionalObjectInput(
        map['environmentFilter'],
        AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeOpdkConfigEnvironmentFilter
            .fromMap,
      ),
    );
  }
}
