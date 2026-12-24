// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addon_config_gateway_plugin_addon_config_gateway_plugin_config.dart';

class const AddonConfigGatewayPluginAddonConfig({
  /// The list of gateway plugin configs for which the addon is enabled.
  /// Structure is documented below.
  required final pulumi.Input<
    List<AddonConfigGatewayPluginAddonConfigGatewayPluginConfig>
  >
  gatewayPluginConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayPluginConfigs':
          pulumi.Input.mapInputValue<
            List<AddonConfigGatewayPluginAddonConfigGatewayPluginConfig>,
            List<Map<String, dynamic>>
          >(
            gatewayPluginConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AddonConfigGatewayPluginAddonConfigGatewayPluginConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayPluginConfigs: pulumi.decodeInput(
        map['gatewayPluginConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AddonConfigGatewayPluginAddonConfigGatewayPluginConfig.fromMap,
        ),
      ),
    );
  }
}
