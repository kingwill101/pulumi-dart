// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addons_config_addons_config_advanced_api_ops_config.dart';
import 'addons_config_addons_config_api_security_config.dart';
import 'addons_config_addons_config_connectors_platform_config.dart';
import 'addons_config_addons_config_integration_config.dart';
import 'addons_config_addons_config_monetization_config.dart';

class const AddonsConfigAddonsConfig({
  /// Configuration for the Advanced API Ops add-on.
  /// Structure is documented below.
  final pulumi.Input<AddonsConfigAddonsConfigAdvancedApiOpsConfig?>?
  advancedApiOpsConfig,

  /// Configuration for the API Security add-on.
  /// Structure is documented below.
  final pulumi.Input<AddonsConfigAddonsConfigApiSecurityConfig?>?
  apiSecurityConfig,

  /// Configuration for the Monetization add-on.
  /// Structure is documented below.
  final pulumi.Input<AddonsConfigAddonsConfigConnectorsPlatformConfig?>?
  connectorsPlatformConfig,

  /// Configuration for the Integration add-on.
  /// Structure is documented below.
  final pulumi.Input<AddonsConfigAddonsConfigIntegrationConfig?>?
  integrationConfig,

  /// Configuration for the Monetization add-on.
  /// Structure is documented below.
  final pulumi.Input<AddonsConfigAddonsConfigMonetizationConfig?>?
  monetizationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedApiOpsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonsConfigAddonsConfigAdvancedApiOpsConfig,
            Map<String, dynamic>
          >(advancedApiOpsConfig, (value) => value.toMap()),
      'apiSecurityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonsConfigAddonsConfigApiSecurityConfig,
            Map<String, dynamic>
          >(apiSecurityConfig, (value) => value.toMap()),
      'connectorsPlatformConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonsConfigAddonsConfigConnectorsPlatformConfig,
            Map<String, dynamic>
          >(connectorsPlatformConfig, (value) => value.toMap()),
      'integrationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonsConfigAddonsConfigIntegrationConfig,
            Map<String, dynamic>
          >(integrationConfig, (value) => value.toMap()),
      'monetizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonsConfigAddonsConfigMonetizationConfig,
            Map<String, dynamic>
          >(monetizationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedApiOpsConfig: pulumi.decodeOptionalObjectInput(
        map['advancedApiOpsConfig'],
        AddonsConfigAddonsConfigAdvancedApiOpsConfig.fromMap,
      ),
      apiSecurityConfig: pulumi.decodeOptionalObjectInput(
        map['apiSecurityConfig'],
        AddonsConfigAddonsConfigApiSecurityConfig.fromMap,
      ),
      connectorsPlatformConfig: pulumi.decodeOptionalObjectInput(
        map['connectorsPlatformConfig'],
        AddonsConfigAddonsConfigConnectorsPlatformConfig.fromMap,
      ),
      integrationConfig: pulumi.decodeOptionalObjectInput(
        map['integrationConfig'],
        AddonsConfigAddonsConfigIntegrationConfig.fromMap,
      ),
      monetizationConfig: pulumi.decodeOptionalObjectInput(
        map['monetizationConfig'],
        AddonsConfigAddonsConfigMonetizationConfig.fromMap,
      ),
    );
  }
}
