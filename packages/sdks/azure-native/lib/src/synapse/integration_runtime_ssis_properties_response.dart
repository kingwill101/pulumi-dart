// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_custom_setup_script_properties_response.dart';
import 'integration_runtime_data_proxy_properties_response.dart';
import 'integration_runtime_ssis_catalog_info_response.dart';

/// SSIS properties for managed integration runtime.
class const IntegrationRuntimeSsisPropertiesResponse({
  /// Catalog information for managed dedicated integration runtime.
  final pulumi.Input<IntegrationRuntimeSsisCatalogInfoResponse?>? catalogInfo,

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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisCatalogInfoResponse,
            Map<String, dynamic>
          >(catalogInfo, (value) => value.toMap()),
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogInfo: pulumi.decodeOptionalObjectInput(
        map['catalogInfo'],
        IntegrationRuntimeSsisCatalogInfoResponse.fromMap,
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
    );
  }
}
