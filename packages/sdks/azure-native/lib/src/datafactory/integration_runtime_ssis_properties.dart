import 'package:pulumi/pulumi.dart' as pulumi;

import 'az_power_shell_setup.dart';
import 'cmdkey_setup.dart';
import 'component_setup.dart';
import 'credential_reference.dart';
import 'environment_variable_setup.dart';
import 'integration_runtime_custom_setup_script_properties.dart';
import 'integration_runtime_data_proxy_properties.dart';
import 'integration_runtime_ssis_catalog_info.dart';
import 'package_store.dart';

/// SSIS properties for managed integration runtime.
class const IntegrationRuntimeSsisProperties({
  /// Catalog information for managed dedicated integration runtime.
  final pulumi.Input<IntegrationRuntimeSsisCatalogInfo?>? catalogInfo,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReference?>? credential,

  /// Custom setup script properties for a managed dedicated integration runtime.
  final pulumi.Input<IntegrationRuntimeCustomSetupScriptProperties?>?
  customSetupScriptProperties,

  /// Data proxy properties for a managed dedicated integration runtime.
  final pulumi.Input<IntegrationRuntimeDataProxyProperties?>?
  dataProxyProperties,

  /// The edition for the SSIS Integration Runtime
  final pulumi.Input<dynamic>? edition,

  /// Custom setup without script properties for a SSIS integration runtime.
  final pulumi.Input<List<dynamic>?>? expressCustomSetupProperties,

  /// License type for bringing your own license scenario.
  final pulumi.Input<dynamic>? licenseType,

  /// Package stores for the SSIS Integration Runtime.
  final pulumi.Input<List<PackageStore>?>? packageStores,
}) {
  /// Typed view of [expressCustomSetupProperties].
  pulumi.Output<
    List<IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion>?
  >?
  get expressCustomSetupPropertiesValue =>
      expressCustomSetupProperties?.toOutput().apply<
        List<IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion
                  >(
                    items,
                    IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisCatalogInfo,
            Map<String, dynamic>
          >(catalogInfo, (value) => value.toMap()),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReference,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'customSetupScriptProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeCustomSetupScriptProperties,
            Map<String, dynamic>
          >(customSetupScriptProperties, (value) => value.toMap()),
      'dataProxyProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeDataProxyProperties,
            Map<String, dynamic>
          >(dataProxyProperties, (value) => value.toMap()),
      'edition': ?edition,
      'expressCustomSetupProperties': ?expressCustomSetupProperties,
      'licenseType': ?licenseType,
      'packageStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<PackageStore>,
            List<Map<String, dynamic>>
          >(
            packageStores,
            (value) =>
                pulumi.Input.encodeList<PackageStore, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogInfo: pulumi.decodeOptionalObjectInput(
        map['catalogInfo'],
        IntegrationRuntimeSsisCatalogInfo.fromMap,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReference.fromMap,
      ),
      customSetupScriptProperties: pulumi.decodeOptionalObjectInput(
        map['customSetupScriptProperties'],
        IntegrationRuntimeCustomSetupScriptProperties.fromMap,
      ),
      dataProxyProperties: pulumi.decodeOptionalObjectInput(
        map['dataProxyProperties'],
        IntegrationRuntimeDataProxyProperties.fromMap,
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], (value) => value),
      expressCustomSetupProperties: pulumi.decodeOptionalInput(
        map['expressCustomSetupProperties'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        (value) => value,
      ),
      packageStores: pulumi.decodeOptionalInput(
        map['packageStores'],
        (value) => pulumi.decodeObjectList(value, PackageStore.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion item =>
      item,
    AzPowerShellSetup item =>
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsAzPowerShellSetup(
        item,
      ),
    CmdkeySetup item =>
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsCmdkeySetup(
        item,
      ),
    ComponentSetup item =>
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsComponentSetup(
        item,
      ),
    EnvironmentVariableSetup item =>
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsEnvironmentVariableSetup(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzPowerShellSetup' =>
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsAzPowerShellSetup(
        AzPowerShellSetup.fromMap(map),
      ),
    'CmdkeySetup' =>
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsCmdkeySetup(
        CmdkeySetup.fromMap(map),
      ),
    'ComponentSetup' =>
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsComponentSetup(
        ComponentSetup.fromMap(map),
      ),
    'EnvironmentVariableSetup' =>
      IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsEnvironmentVariableSetup(
        EnvironmentVariableSetup.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion discriminator',
    ),
  };
}

final class const IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsAzPowerShellSetup(
  final AzPowerShellSetup value,
) extends IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzPowerShellSetup',
    ...value.toMap(),
  };
}

final class const IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsCmdkeySetup(
  final CmdkeySetup value,
) extends IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CmdkeySetup', ...value.toMap()};
}

final class const IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsComponentSetup(
  final ComponentSetup value,
) extends IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ComponentSetup', ...value.toMap()};
}

final class const IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnionAsEnvironmentVariableSetup(
  final EnvironmentVariableSetup value,
) extends IntegrationRuntimeSsisPropertiesExpressCustomSetupPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'EnvironmentVariableSetup',
    ...value.toMap(),
  };
}
