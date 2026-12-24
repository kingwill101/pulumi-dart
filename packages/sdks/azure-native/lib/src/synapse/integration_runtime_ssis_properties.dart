// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_custom_setup_script_properties.dart';
import 'integration_runtime_data_proxy_properties.dart';
import 'integration_runtime_ssis_catalog_info.dart';

/// SSIS properties for managed integration runtime.
class const IntegrationRuntimeSsisProperties({
  /// Catalog information for managed dedicated integration runtime.
  final pulumi.Input<IntegrationRuntimeSsisCatalogInfo?>? catalogInfo,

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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisCatalogInfo,
            Map<String, dynamic>
          >(catalogInfo, (value) => value.toMap()),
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogInfo: pulumi.decodeOptionalObjectInput(
        map['catalogInfo'],
        IntegrationRuntimeSsisCatalogInfo.fromMap,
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
    );
  }
}
