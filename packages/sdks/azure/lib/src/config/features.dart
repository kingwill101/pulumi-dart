// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'features_api_management.dart';
import 'features_app_configuration.dart';
import 'features_application_insights.dart';
import 'features_cognitive_account.dart';
import 'features_databricks_workspace.dart';
import 'features_enhanced_validation.dart';
import 'features_key_vault.dart';
import 'features_log_analytics_workspace.dart';
import 'features_machine_learning.dart';
import 'features_managed_disk.dart';
import 'features_netapp.dart';
import 'features_postgresql_flexible_server.dart';
import 'features_recovery_service.dart';
import 'features_recovery_services_vaults.dart';
import 'features_resource_group.dart';
import 'features_servicebus.dart';
import 'features_storage.dart';
import 'features_subscription.dart';
import 'features_template_deployment.dart';
import 'features_virtual_machine.dart';
import 'features_virtual_machine_scale_set.dart';

class const Features({
  final pulumi.Input<FeaturesApiManagement?>? apiManagement,
  final pulumi.Input<FeaturesAppConfiguration?>? appConfiguration,
  final pulumi.Input<FeaturesApplicationInsights?>? applicationInsights,
  final pulumi.Input<FeaturesCognitiveAccount?>? cognitiveAccount,
  final pulumi.Input<FeaturesDatabricksWorkspace?>? databricksWorkspace,
  final pulumi.Input<FeaturesEnhancedValidation?>? enhancedValidation,
  final pulumi.Input<FeaturesKeyVault?>? keyVault,
  final pulumi.Input<FeaturesLogAnalyticsWorkspace?>? logAnalyticsWorkspace,
  final pulumi.Input<FeaturesMachineLearning?>? machineLearning,
  final pulumi.Input<FeaturesManagedDisk?>? managedDisk,
  final pulumi.Input<FeaturesNetapp?>? netapp,

  /// Whether to set the resource ID into state before polling asynchronous operations for completion. Defaults to `false`.
  final pulumi.Input<bool?>? persistIdOnCreateBeforePollingForCompletion,
  final pulumi.Input<FeaturesPostgresqlFlexibleServer?>?
  postgresqlFlexibleServer,
  final pulumi.Input<FeaturesRecoveryService?>? recoveryService,
  final pulumi.Input<FeaturesRecoveryServicesVaults?>? recoveryServicesVaults,
  final pulumi.Input<FeaturesResourceGroup?>? resourceGroup,
  final pulumi.Input<FeaturesServicebus?>? servicebus,

  /// Whether to skip the import check and allow the provider to overwrite existing remote resources if present. Defaults to `false`.
  final pulumi.Input<bool?>?
  skipImportCheckOnCreateAndAllowOverwritingExistingResources,
  final pulumi.Input<FeaturesStorage?>? storage,
  final pulumi.Input<FeaturesSubscription?>? subscription,
  final pulumi.Input<FeaturesTemplateDeployment?>? templateDeployment,
  final pulumi.Input<FeaturesVirtualMachine?>? virtualMachine,
  final pulumi.Input<FeaturesVirtualMachineScaleSet?>? virtualMachineScaleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagement':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesApiManagement,
            Map<String, dynamic>
          >(apiManagement, (value) => value.toMap()),
      'appConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesAppConfiguration,
            Map<String, dynamic>
          >(appConfiguration, (value) => value.toMap()),
      'applicationInsights':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesApplicationInsights,
            Map<String, dynamic>
          >(applicationInsights, (value) => value.toMap()),
      'cognitiveAccount':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesCognitiveAccount,
            Map<String, dynamic>
          >(cognitiveAccount, (value) => value.toMap()),
      'databricksWorkspace':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesDatabricksWorkspace,
            Map<String, dynamic>
          >(databricksWorkspace, (value) => value.toMap()),
      'enhancedValidation':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesEnhancedValidation,
            Map<String, dynamic>
          >(enhancedValidation, (value) => value.toMap()),
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesKeyVault,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'logAnalyticsWorkspace':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesLogAnalyticsWorkspace,
            Map<String, dynamic>
          >(logAnalyticsWorkspace, (value) => value.toMap()),
      'machineLearning':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesMachineLearning,
            Map<String, dynamic>
          >(machineLearning, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesManagedDisk,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'netapp':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesNetapp,
            Map<String, dynamic>
          >(netapp, (value) => value.toMap()),
      'persistIdOnCreateBeforePollingForCompletion':
          ?persistIdOnCreateBeforePollingForCompletion,
      'postgresqlFlexibleServer':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesPostgresqlFlexibleServer,
            Map<String, dynamic>
          >(postgresqlFlexibleServer, (value) => value.toMap()),
      'recoveryService':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesRecoveryService,
            Map<String, dynamic>
          >(recoveryService, (value) => value.toMap()),
      'recoveryServicesVaults':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesRecoveryServicesVaults,
            Map<String, dynamic>
          >(recoveryServicesVaults, (value) => value.toMap()),
      'resourceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesResourceGroup,
            Map<String, dynamic>
          >(resourceGroup, (value) => value.toMap()),
      'servicebus':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesServicebus,
            Map<String, dynamic>
          >(servicebus, (value) => value.toMap()),
      'skipImportCheckOnCreateAndAllowOverwritingExistingResources':
          ?skipImportCheckOnCreateAndAllowOverwritingExistingResources,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'subscription':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesSubscription,
            Map<String, dynamic>
          >(subscription, (value) => value.toMap()),
      'templateDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesTemplateDeployment,
            Map<String, dynamic>
          >(templateDeployment, (value) => value.toMap()),
      'virtualMachine':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesVirtualMachine,
            Map<String, dynamic>
          >(virtualMachine, (value) => value.toMap()),
      'virtualMachineScaleSet':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesVirtualMachineScaleSet,
            Map<String, dynamic>
          >(virtualMachineScaleSet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagement: pulumi.decodeOptionalObjectInput(
        map['apiManagement'],
        FeaturesApiManagement.fromMap,
      ),
      appConfiguration: pulumi.decodeOptionalObjectInput(
        map['appConfiguration'],
        FeaturesAppConfiguration.fromMap,
      ),
      applicationInsights: pulumi.decodeOptionalObjectInput(
        map['applicationInsights'],
        FeaturesApplicationInsights.fromMap,
      ),
      cognitiveAccount: pulumi.decodeOptionalObjectInput(
        map['cognitiveAccount'],
        FeaturesCognitiveAccount.fromMap,
      ),
      databricksWorkspace: pulumi.decodeOptionalObjectInput(
        map['databricksWorkspace'],
        FeaturesDatabricksWorkspace.fromMap,
      ),
      enhancedValidation: pulumi.decodeOptionalObjectInput(
        map['enhancedValidation'],
        FeaturesEnhancedValidation.fromMap,
      ),
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        FeaturesKeyVault.fromMap,
      ),
      logAnalyticsWorkspace: pulumi.decodeOptionalObjectInput(
        map['logAnalyticsWorkspace'],
        FeaturesLogAnalyticsWorkspace.fromMap,
      ),
      machineLearning: pulumi.decodeOptionalObjectInput(
        map['machineLearning'],
        FeaturesMachineLearning.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        FeaturesManagedDisk.fromMap,
      ),
      netapp: pulumi.decodeOptionalObjectInput(
        map['netapp'],
        FeaturesNetapp.fromMap,
      ),
      persistIdOnCreateBeforePollingForCompletion: pulumi.decodeOptionalInput(
        map['persistIdOnCreateBeforePollingForCompletion'],
        pulumi.decodeBool,
      ),
      postgresqlFlexibleServer: pulumi.decodeOptionalObjectInput(
        map['postgresqlFlexibleServer'],
        FeaturesPostgresqlFlexibleServer.fromMap,
      ),
      recoveryService: pulumi.decodeOptionalObjectInput(
        map['recoveryService'],
        FeaturesRecoveryService.fromMap,
      ),
      recoveryServicesVaults: pulumi.decodeOptionalObjectInput(
        map['recoveryServicesVaults'],
        FeaturesRecoveryServicesVaults.fromMap,
      ),
      resourceGroup: pulumi.decodeOptionalObjectInput(
        map['resourceGroup'],
        FeaturesResourceGroup.fromMap,
      ),
      servicebus: pulumi.decodeOptionalObjectInput(
        map['servicebus'],
        FeaturesServicebus.fromMap,
      ),
      skipImportCheckOnCreateAndAllowOverwritingExistingResources: pulumi
          .decodeOptionalInput(
            map['skipImportCheckOnCreateAndAllowOverwritingExistingResources'],
            pulumi.decodeBool,
          ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        FeaturesStorage.fromMap,
      ),
      subscription: pulumi.decodeOptionalObjectInput(
        map['subscription'],
        FeaturesSubscription.fromMap,
      ),
      templateDeployment: pulumi.decodeOptionalObjectInput(
        map['templateDeployment'],
        FeaturesTemplateDeployment.fromMap,
      ),
      virtualMachine: pulumi.decodeOptionalObjectInput(
        map['virtualMachine'],
        FeaturesVirtualMachine.fromMap,
      ),
      virtualMachineScaleSet: pulumi.decodeOptionalObjectInput(
        map['virtualMachineScaleSet'],
        FeaturesVirtualMachineScaleSet.fromMap,
      ),
    );
  }
}
