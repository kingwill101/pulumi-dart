// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addon_config_gateway_plugin_addon_config_gateway_plugin_config_apigee_edge_config.dart';
import 'addon_config_gateway_plugin_addon_config_gateway_plugin_config_apigee_opdk_config.dart';
import 'addon_config_gateway_plugin_addon_config_gateway_plugin_config_apigee_xhybrid_config.dart';

class const AddonConfigGatewayPluginAddonConfigGatewayPluginConfig({
  /// Configuration for Apigee Edge gateways.
  /// Structure is documented below.
  final pulumi.Input<
    AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeEdgeConfig?
  >?
  apigeeEdgeConfig,

  /// Configuration for Apigee OPDK gateways.
  /// Structure is documented below.
  final pulumi.Input<
    AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeOpdkConfig?
  >?
  apigeeOpdkConfig,

  /// Configuration for Apigee X and Apigee Hybrid gateways.
  /// Structure is documented below.
  final pulumi.Input<
    AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeXHybridConfig?
  >?
  apigeeXHybridConfig,

  /// The name of the gateway plugin instance for which the config is to be specified.
  /// Format: projects/{project}/locations/{location}/plugins/{plugin}/instances/{instance}
  required final pulumi.Input<String> pluginInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apigeeEdgeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeEdgeConfig,
            Map<String, dynamic>
          >(apigeeEdgeConfig, (value) => value.toMap()),
      'apigeeOpdkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeOpdkConfig,
            Map<String, dynamic>
          >(apigeeOpdkConfig, (value) => value.toMap()),
      'apigeeXHybridConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeXHybridConfig,
            Map<String, dynamic>
          >(apigeeXHybridConfig, (value) => value.toMap()),
      'pluginInstance': pluginInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apigeeEdgeConfig: pulumi.decodeOptionalObjectInput(
        map['apigeeEdgeConfig'],
        AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeEdgeConfig
            .fromMap,
      ),
      apigeeOpdkConfig: pulumi.decodeOptionalObjectInput(
        map['apigeeOpdkConfig'],
        AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeOpdkConfig
            .fromMap,
      ),
      apigeeXHybridConfig: pulumi.decodeOptionalObjectInput(
        map['apigeeXHybridConfig'],
        AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeXHybridConfig
            .fromMap,
      ),
      pluginInstance: pulumi.decodeInput(
        map['pluginInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
