import 'package:pulumi/pulumi.dart' as pulumi;

import 'az_power_shell_setup_response.dart';
import 'cmdkey_setup_response.dart';
import 'component_setup_response.dart';
import 'credential_reference_response.dart';
import 'environment_variable_setup_response.dart';
import 'integration_runtime_custom_setup_script_properties_response.dart';
import 'integration_runtime_data_proxy_properties_response.dart';
import 'integration_runtime_ssis_catalog_info_response.dart';
import 'package_store_response.dart';

/// SSIS properties for managed integration runtime.
class const IntegrationRuntimeSsisPropertiesResponse({
  /// Catalog information for managed dedicated integration runtime.
  final pulumi.Input<IntegrationRuntimeSsisCatalogInfoResponse?>? catalogInfo,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// Custom setup script properties for a managed dedicated integration runtime.
  final pulumi.Input<IntegrationRuntimeCustomSetupScriptPropertiesResponse?>?
  customSetupScriptProperties,

  /// Data proxy properties for a managed dedicated integration runtime.
  final pulumi.Input<IntegrationRuntimeDataProxyPropertiesResponse?>?
  dataProxyProperties,

  /// The edition for the SSIS Integration Runtime
  final pulumi.Input<String?>? edition,

  /// Custom setup without script properties for a SSIS integration runtime.
  final pulumi.Input<List<dynamic>?>? expressCustomSetupProperties,

  /// License type for bringing your own license scenario.
  final pulumi.Input<String?>? licenseType,

  /// Package stores for the SSIS Integration Runtime.
  final pulumi.Input<List<PackageStoreResponse>?>? packageStores,
}) {
  /// Typed view of [expressCustomSetupProperties].
  pulumi.Output<
    List<
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion
    >?
  >?
  get expressCustomSetupPropertiesValue =>
      expressCustomSetupProperties?.toOutput().apply<
        List<
          IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion
                  >(
                    items,
                    IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisCatalogInfoResponse,
            Map<String, dynamic>
          >(catalogInfo, (value) => value.toMap()),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'customSetupScriptProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeCustomSetupScriptPropertiesResponse,
            Map<String, dynamic>
          >(customSetupScriptProperties, (value) => value.toMap()),
      'dataProxyProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeDataProxyPropertiesResponse,
            Map<String, dynamic>
          >(dataProxyProperties, (value) => value.toMap()),
      'edition': ?edition,
      'expressCustomSetupProperties': ?expressCustomSetupProperties,
      'licenseType': ?licenseType,
      'packageStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<PackageStoreResponse>,
            List<Map<String, dynamic>>
          >(
            packageStores,
            (value) =>
                pulumi.Input.encodeList<
                  PackageStoreResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogInfo: pulumi.decodeOptionalObjectInput(
        map['catalogInfo'],
        IntegrationRuntimeSsisCatalogInfoResponse.fromMap,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      customSetupScriptProperties: pulumi.decodeOptionalObjectInput(
        map['customSetupScriptProperties'],
        IntegrationRuntimeCustomSetupScriptPropertiesResponse.fromMap,
      ),
      dataProxyProperties: pulumi.decodeOptionalObjectInput(
        map['dataProxyProperties'],
        IntegrationRuntimeDataProxyPropertiesResponse.fromMap,
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      expressCustomSetupProperties: pulumi.decodeOptionalInput(
        map['expressCustomSetupProperties'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      packageStores: pulumi.decodeOptionalInput(
        map['packageStores'],
        (value) => pulumi.decodeObjectList(value, PackageStoreResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion
    item =>
      item,
    AzPowerShellSetupResponse item =>
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsAzPowerShellSetupResponse(
        item,
      ),
    CmdkeySetupResponse item =>
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsCmdkeySetupResponse(
        item,
      ),
    ComponentSetupResponse item =>
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsComponentSetupResponse(
        item,
      ),
    EnvironmentVariableSetupResponse item =>
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsEnvironmentVariableSetupResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzPowerShellSetup' =>
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsAzPowerShellSetupResponse(
        AzPowerShellSetupResponse.fromMap(map),
      ),
    'CmdkeySetup' =>
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsCmdkeySetupResponse(
        CmdkeySetupResponse.fromMap(map),
      ),
    'ComponentSetup' =>
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsComponentSetupResponse(
        ComponentSetupResponse.fromMap(map),
      ),
    'EnvironmentVariableSetup' =>
      IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsEnvironmentVariableSetupResponse(
        EnvironmentVariableSetupResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion discriminator',
    ),
  };
}

final class const IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsAzPowerShellSetupResponse(
  final AzPowerShellSetupResponse value,
) extends
    IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzPowerShellSetup',
    ...value.toMap(),
  };
}

final class const IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsCmdkeySetupResponse(
  final CmdkeySetupResponse value,
) extends
    IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CmdkeySetup', ...value.toMap()};
}

final class const IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsComponentSetupResponse(
  final ComponentSetupResponse value,
) extends
    IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ComponentSetup', ...value.toMap()};
}

final class const IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnionAsEnvironmentVariableSetupResponse(
  final EnvironmentVariableSetupResponse value,
) extends
    IntegrationRuntimeSsisPropertiesResponseExpressCustomSetupPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'EnvironmentVariableSetup',
    ...value.toMap(),
  };
}
