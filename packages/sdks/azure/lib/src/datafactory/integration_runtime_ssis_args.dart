// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_ssis_catalog_info.dart';
import 'integration_runtime_ssis_copy_compute_scale.dart';
import 'integration_runtime_ssis_custom_setup_script.dart';
import 'integration_runtime_ssis_express_custom_setup.dart';
import 'integration_runtime_ssis_express_vnet_integration.dart';
import 'integration_runtime_ssis_package_store.dart';
import 'integration_runtime_ssis_pipeline_external_compute_scale.dart';
import 'integration_runtime_ssis_proxy.dart';
import 'integration_runtime_ssis_vnet_integration.dart';

/// {@template pulumi_datafactory_integration_runtime_ssis_integration_runtime_ssis_args_doc}
/// The set of arguments for IntegrationRuntimeSsis.
/// {@endtemplate}
/// {@macro pulumi_datafactory_integration_runtime_ssis_integration_runtime_ssis_args_doc}
class const IntegrationRuntimeSsisArgs({
  /// A `catalogInfo` block as defined below.
  final pulumi.Input<IntegrationRuntimeSsisCatalogInfo?>? catalogInfo,

  /// One `copyComputeScale` block as defined below.
  final pulumi.Input<IntegrationRuntimeSsisCopyComputeScale?>? copyComputeScale,

  /// The name of a Data Factory Credential that the SSIS integration will use to access data sources. For example, `azure.datafactory.CredentialUserManagedIdentity`
  ///
  /// &gt; **Note:** If `credentialName` is omitted, the integration runtime will use the Data Factory assigned identity.
  final pulumi.Input<String?>? credentialName,

  /// A `customSetupScript` block as defined below.
  final pulumi.Input<IntegrationRuntimeSsisCustomSetupScript?>?
  customSetupScript,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// The Azure-SSIS Integration Runtime edition. Valid values are `Standard` and `Enterprise`. Defaults to `Standard`.
  final pulumi.Input<String?>? edition,

  /// An `expressCustomSetup` block as defined below.
  final pulumi.Input<IntegrationRuntimeSsisExpressCustomSetup?>?
  expressCustomSetup,

  /// A `expressVnetIntegration` block as defined below.
  final pulumi.Input<IntegrationRuntimeSsisExpressVnetIntegration?>?
  expressVnetIntegration,

  /// The type of the license that is used. Valid values are `LicenseIncluded` and `BasePrice`. Defaults to `LicenseIncluded`.
  final pulumi.Input<String?>? licenseType,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Defines the maximum parallel executions per node. Defaults to `1`. Max is `1`.
  final pulumi.Input<int?>? maxParallelExecutionsPerNode,

  /// Specifies the name of the Azure-SSIS Integration Runtime. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// The size of the nodes on which the Azure-SSIS Integration Runtime runs. Valid values are: `Standard_D2_v3`, `Standard_D4_v3`, `Standard_D8_v3`, `Standard_D16_v3`, `Standard_D32_v3`, `Standard_D64_v3`, `Standard_E2_v3`, `Standard_E4_v3`, `Standard_E8_v3`, `Standard_E16_v3`, `Standard_E32_v3`, `Standard_E64_v3`, `Standard_D1_v2`, `Standard_D2_v2`, `Standard_D3_v2`, `Standard_D4_v2`, `Standard_A4_v2` and `Standard_A8_v2`
  required final pulumi.Input<String> nodeSize,

  /// Number of nodes for the Azure-SSIS Integration Runtime. Max is `10`. Defaults to `1`.
  final pulumi.Input<int?>? numberOfNodes,

  /// One or more `packageStore` block as defined below.
  final pulumi.Input<List<IntegrationRuntimeSsisPackageStore>?>? packageStores,

  /// One `pipelineExternalComputeScale` block as defined below.
  final pulumi.Input<IntegrationRuntimeSsisPipelineExternalComputeScale?>?
  pipelineExternalComputeScale,

  /// A `proxy` block as defined below.
  final pulumi.Input<IntegrationRuntimeSsisProxy?>? proxy,

  /// A `vnetIntegration` block as defined below.
  final pulumi.Input<IntegrationRuntimeSsisVnetIntegration?>? vnetIntegration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisCatalogInfo,
            Map<String, dynamic>
          >(catalogInfo, (value) => value.toMap()),
      'copyComputeScale':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisCopyComputeScale,
            Map<String, dynamic>
          >(copyComputeScale, (value) => value.toMap()),
      'credentialName': ?credentialName,
      'customSetupScript':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisCustomSetupScript,
            Map<String, dynamic>
          >(customSetupScript, (value) => value.toMap()),
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'edition': ?edition,
      'expressCustomSetup':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisExpressCustomSetup,
            Map<String, dynamic>
          >(expressCustomSetup, (value) => value.toMap()),
      'expressVnetIntegration':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisExpressVnetIntegration,
            Map<String, dynamic>
          >(expressVnetIntegration, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'location': ?location,
      'maxParallelExecutionsPerNode': ?maxParallelExecutionsPerNode,
      'name': ?name,
      'nodeSize': nodeSize,
      'numberOfNodes': ?numberOfNodes,
      'packageStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<IntegrationRuntimeSsisPackageStore>,
            List<Map<String, dynamic>>
          >(
            packageStores,
            (value) =>
                pulumi.Input.encodeList<
                  IntegrationRuntimeSsisPackageStore,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pipelineExternalComputeScale':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisPipelineExternalComputeScale,
            Map<String, dynamic>
          >(pipelineExternalComputeScale, (value) => value.toMap()),
      'proxy':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisProxy,
            Map<String, dynamic>
          >(proxy, (value) => value.toMap()),
      'vnetIntegration':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisVnetIntegration,
            Map<String, dynamic>
          >(vnetIntegration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogInfo: pulumi.decodeOptionalObjectInput(
        map['catalogInfo'],
        IntegrationRuntimeSsisCatalogInfo.fromMap,
      ),
      copyComputeScale: pulumi.decodeOptionalObjectInput(
        map['copyComputeScale'],
        IntegrationRuntimeSsisCopyComputeScale.fromMap,
      ),
      credentialName: pulumi.decodeOptionalInput(
        map['credentialName'],
        pulumi.decodeString,
      ),
      customSetupScript: pulumi.decodeOptionalObjectInput(
        map['customSetupScript'],
        IntegrationRuntimeSsisCustomSetupScript.fromMap,
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      expressCustomSetup: pulumi.decodeOptionalObjectInput(
        map['expressCustomSetup'],
        IntegrationRuntimeSsisExpressCustomSetup.fromMap,
      ),
      expressVnetIntegration: pulumi.decodeOptionalObjectInput(
        map['expressVnetIntegration'],
        IntegrationRuntimeSsisExpressVnetIntegration.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxParallelExecutionsPerNode: pulumi.decodeOptionalInput(
        map['maxParallelExecutionsPerNode'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeSize: pulumi.decodeInput(map['nodeSize'], pulumi.decodeString),
      numberOfNodes: pulumi.decodeOptionalInput(
        map['numberOfNodes'],
        pulumi.decodeInt,
      ),
      packageStores: pulumi.decodeOptionalInput(
        map['packageStores'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationRuntimeSsisPackageStore.fromMap,
        ),
      ),
      pipelineExternalComputeScale: pulumi.decodeOptionalObjectInput(
        map['pipelineExternalComputeScale'],
        IntegrationRuntimeSsisPipelineExternalComputeScale.fromMap,
      ),
      proxy: pulumi.decodeOptionalObjectInput(
        map['proxy'],
        IntegrationRuntimeSsisProxy.fromMap,
      ),
      vnetIntegration: pulumi.decodeOptionalObjectInput(
        map['vnetIntegration'],
        IntegrationRuntimeSsisVnetIntegration.fromMap,
      ),
    );
  }
}
