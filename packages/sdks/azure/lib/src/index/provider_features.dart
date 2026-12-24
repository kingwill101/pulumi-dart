// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider_features_api_management.dart';
import 'provider_features_app_configuration.dart';
import 'provider_features_application_insights.dart';
import 'provider_features_cognitive_account.dart';
import 'provider_features_databricks_workspace.dart';
import 'provider_features_enhanced_validation.dart';
import 'provider_features_key_vault.dart';
import 'provider_features_log_analytics_workspace.dart';
import 'provider_features_machine_learning.dart';
import 'provider_features_managed_disk.dart';
import 'provider_features_netapp.dart';
import 'provider_features_postgresql_flexible_server.dart';
import 'provider_features_recovery_service.dart';
import 'provider_features_recovery_services_vaults.dart';
import 'provider_features_resource_group.dart';
import 'provider_features_servicebus.dart';
import 'provider_features_storage.dart';
import 'provider_features_subscription.dart';
import 'provider_features_template_deployment.dart';
import 'provider_features_virtual_machine.dart';
import 'provider_features_virtual_machine_scale_set.dart';

class const ProviderFeatures({
  final pulumi.Input<ProviderFeaturesApiManagement?>? apiManagement,
  final pulumi.Input<ProviderFeaturesAppConfiguration?>? appConfiguration,
  final pulumi.Input<ProviderFeaturesApplicationInsights?>? applicationInsights,
  final pulumi.Input<ProviderFeaturesCognitiveAccount?>? cognitiveAccount,
  final pulumi.Input<ProviderFeaturesDatabricksWorkspace?>? databricksWorkspace,
  final pulumi.Input<ProviderFeaturesEnhancedValidation?>? enhancedValidation,
  final pulumi.Input<ProviderFeaturesKeyVault?>? keyVault,
  final pulumi.Input<ProviderFeaturesLogAnalyticsWorkspace?>?
  logAnalyticsWorkspace,
  final pulumi.Input<ProviderFeaturesMachineLearning?>? machineLearning,
  final pulumi.Input<ProviderFeaturesManagedDisk?>? managedDisk,
  final pulumi.Input<ProviderFeaturesNetapp?>? netapp,

  /// Whether to set the resource ID into state before polling asynchronous operations for completion. Defaults to `false`.
  final pulumi.Input<bool?>? persistIdOnCreateBeforePollingForCompletion,
  final pulumi.Input<ProviderFeaturesPostgresqlFlexibleServer?>?
  postgresqlFlexibleServer,
  final pulumi.Input<ProviderFeaturesRecoveryService?>? recoveryService,
  final pulumi.Input<ProviderFeaturesRecoveryServicesVaults?>?
  recoveryServicesVaults,
  final pulumi.Input<ProviderFeaturesResourceGroup?>? resourceGroup,
  final pulumi.Input<ProviderFeaturesServicebus?>? servicebus,

  /// Whether to skip the import check and allow the provider to overwrite existing remote resources if present. Defaults to `false`.
  final pulumi.Input<bool?>?
  skipImportCheckOnCreateAndAllowOverwritingExistingResources,
  final pulumi.Input<ProviderFeaturesStorage?>? storage,
  final pulumi.Input<ProviderFeaturesSubscription?>? subscription,
  final pulumi.Input<ProviderFeaturesTemplateDeployment?>? templateDeployment,
  final pulumi.Input<ProviderFeaturesVirtualMachine?>? virtualMachine,
  final pulumi.Input<ProviderFeaturesVirtualMachineScaleSet?>?
  virtualMachineScaleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagement':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesApiManagement,
            Map<String, dynamic>
          >(apiManagement, (value) => value.toMap()),
      'appConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesAppConfiguration,
            Map<String, dynamic>
          >(appConfiguration, (value) => value.toMap()),
      'applicationInsights':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesApplicationInsights,
            Map<String, dynamic>
          >(applicationInsights, (value) => value.toMap()),
      'cognitiveAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesCognitiveAccount,
            Map<String, dynamic>
          >(cognitiveAccount, (value) => value.toMap()),
      'databricksWorkspace':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesDatabricksWorkspace,
            Map<String, dynamic>
          >(databricksWorkspace, (value) => value.toMap()),
      'enhancedValidation':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesEnhancedValidation,
            Map<String, dynamic>
          >(enhancedValidation, (value) => value.toMap()),
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesKeyVault,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'logAnalyticsWorkspace':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesLogAnalyticsWorkspace,
            Map<String, dynamic>
          >(logAnalyticsWorkspace, (value) => value.toMap()),
      'machineLearning':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesMachineLearning,
            Map<String, dynamic>
          >(machineLearning, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesManagedDisk,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'netapp':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesNetapp,
            Map<String, dynamic>
          >(netapp, (value) => value.toMap()),
      'persistIdOnCreateBeforePollingForCompletion':
          ?persistIdOnCreateBeforePollingForCompletion,
      'postgresqlFlexibleServer':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesPostgresqlFlexibleServer,
            Map<String, dynamic>
          >(postgresqlFlexibleServer, (value) => value.toMap()),
      'recoveryService':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesRecoveryService,
            Map<String, dynamic>
          >(recoveryService, (value) => value.toMap()),
      'recoveryServicesVaults':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesRecoveryServicesVaults,
            Map<String, dynamic>
          >(recoveryServicesVaults, (value) => value.toMap()),
      'resourceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesResourceGroup,
            Map<String, dynamic>
          >(resourceGroup, (value) => value.toMap()),
      'servicebus':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesServicebus,
            Map<String, dynamic>
          >(servicebus, (value) => value.toMap()),
      'skipImportCheckOnCreateAndAllowOverwritingExistingResources':
          ?skipImportCheckOnCreateAndAllowOverwritingExistingResources,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'subscription':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesSubscription,
            Map<String, dynamic>
          >(subscription, (value) => value.toMap()),
      'templateDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesTemplateDeployment,
            Map<String, dynamic>
          >(templateDeployment, (value) => value.toMap()),
      'virtualMachine':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesVirtualMachine,
            Map<String, dynamic>
          >(virtualMachine, (value) => value.toMap()),
      'virtualMachineScaleSet':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderFeaturesVirtualMachineScaleSet,
            Map<String, dynamic>
          >(virtualMachineScaleSet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagement: pulumi.decodeOptionalObjectInput(
        map['apiManagement'],
        ProviderFeaturesApiManagement.fromMap,
      ),
      appConfiguration: pulumi.decodeOptionalObjectInput(
        map['appConfiguration'],
        ProviderFeaturesAppConfiguration.fromMap,
      ),
      applicationInsights: pulumi.decodeOptionalObjectInput(
        map['applicationInsights'],
        ProviderFeaturesApplicationInsights.fromMap,
      ),
      cognitiveAccount: pulumi.decodeOptionalObjectInput(
        map['cognitiveAccount'],
        ProviderFeaturesCognitiveAccount.fromMap,
      ),
      databricksWorkspace: pulumi.decodeOptionalObjectInput(
        map['databricksWorkspace'],
        ProviderFeaturesDatabricksWorkspace.fromMap,
      ),
      enhancedValidation: pulumi.decodeOptionalObjectInput(
        map['enhancedValidation'],
        ProviderFeaturesEnhancedValidation.fromMap,
      ),
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        ProviderFeaturesKeyVault.fromMap,
      ),
      logAnalyticsWorkspace: pulumi.decodeOptionalObjectInput(
        map['logAnalyticsWorkspace'],
        ProviderFeaturesLogAnalyticsWorkspace.fromMap,
      ),
      machineLearning: pulumi.decodeOptionalObjectInput(
        map['machineLearning'],
        ProviderFeaturesMachineLearning.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ProviderFeaturesManagedDisk.fromMap,
      ),
      netapp: pulumi.decodeOptionalObjectInput(
        map['netapp'],
        ProviderFeaturesNetapp.fromMap,
      ),
      persistIdOnCreateBeforePollingForCompletion: pulumi.decodeOptionalInput(
        map['persistIdOnCreateBeforePollingForCompletion'],
        pulumi.decodeBool,
      ),
      postgresqlFlexibleServer: pulumi.decodeOptionalObjectInput(
        map['postgresqlFlexibleServer'],
        ProviderFeaturesPostgresqlFlexibleServer.fromMap,
      ),
      recoveryService: pulumi.decodeOptionalObjectInput(
        map['recoveryService'],
        ProviderFeaturesRecoveryService.fromMap,
      ),
      recoveryServicesVaults: pulumi.decodeOptionalObjectInput(
        map['recoveryServicesVaults'],
        ProviderFeaturesRecoveryServicesVaults.fromMap,
      ),
      resourceGroup: pulumi.decodeOptionalObjectInput(
        map['resourceGroup'],
        ProviderFeaturesResourceGroup.fromMap,
      ),
      servicebus: pulumi.decodeOptionalObjectInput(
        map['servicebus'],
        ProviderFeaturesServicebus.fromMap,
      ),
      skipImportCheckOnCreateAndAllowOverwritingExistingResources: pulumi
          .decodeOptionalInput(
            map['skipImportCheckOnCreateAndAllowOverwritingExistingResources'],
            pulumi.decodeBool,
          ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        ProviderFeaturesStorage.fromMap,
      ),
      subscription: pulumi.decodeOptionalObjectInput(
        map['subscription'],
        ProviderFeaturesSubscription.fromMap,
      ),
      templateDeployment: pulumi.decodeOptionalObjectInput(
        map['templateDeployment'],
        ProviderFeaturesTemplateDeployment.fromMap,
      ),
      virtualMachine: pulumi.decodeOptionalObjectInput(
        map['virtualMachine'],
        ProviderFeaturesVirtualMachine.fromMap,
      ),
      virtualMachineScaleSet: pulumi.decodeOptionalObjectInput(
        map['virtualMachineScaleSet'],
        ProviderFeaturesVirtualMachineScaleSet.fromMap,
      ),
    );
  }
}
