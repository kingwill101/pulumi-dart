import 'package:pulumi/pulumi.dart' as pulumi;

enum ManagedPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aPIGatewayServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/APIGatewayServiceRolePolicy",
  ),
  aWSAccountActivityAccess("arn:aws:iam::aws:policy/AWSAccountActivityAccess"),
  aWSAccountManagementFullAccess(
    "arn:aws:iam::aws:policy/AWSAccountManagementFullAccess",
  ),
  aWSAccountManagementReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSAccountManagementReadOnlyAccess",
  ),
  aWSAccountUsageReportAccess(
    "arn:aws:iam::aws:policy/AWSAccountUsageReportAccess",
  ),
  aWSAgentlessDiscoveryService(
    "arn:aws:iam::aws:policy/AWSAgentlessDiscoveryService",
  ),
  aWSAppFabricFullAccess("arn:aws:iam::aws:policy/AWSAppFabricFullAccess"),
  aWSAppFabricReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSAppFabricReadOnlyAccess",
  ),
  aWSAppFabricServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSAppFabricServiceRolePolicy",
  ),
  aWSAppMeshEnvoyAccess("arn:aws:iam::aws:policy/AWSAppMeshEnvoyAccess"),
  aWSAppMeshFullAccess("arn:aws:iam::aws:policy/AWSAppMeshFullAccess"),
  aWSAppMeshPreviewEnvoyAccess(
    "arn:aws:iam::aws:policy/AWSAppMeshPreviewEnvoyAccess",
  ),
  aWSAppMeshPreviewServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSAppMeshPreviewServiceRolePolicy",
  ),
  aWSAppMeshReadOnly("arn:aws:iam::aws:policy/AWSAppMeshReadOnly"),
  aWSAppMeshServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSAppMeshServiceRolePolicy",
  ),
  aWSAppRunnerFullAccess("arn:aws:iam::aws:policy/AWSAppRunnerFullAccess"),
  aWSAppRunnerReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSAppRunnerReadOnlyAccess",
  ),
  aWSAppRunnerServicePolicyForECRAccess(
    "arn:aws:iam::aws:policy/service-role/AWSAppRunnerServicePolicyForECRAccess",
  ),
  aWSAppSyncAdministrator("arn:aws:iam::aws:policy/AWSAppSyncAdministrator"),
  aWSAppSyncInvokeFullAccess(
    "arn:aws:iam::aws:policy/AWSAppSyncInvokeFullAccess",
  ),
  aWSAppSyncPushToCloudWatchLogs(
    "arn:aws:iam::aws:policy/service-role/AWSAppSyncPushToCloudWatchLogs",
  ),
  aWSAppSyncSchemaAuthor("arn:aws:iam::aws:policy/AWSAppSyncSchemaAuthor"),
  aWSAppSyncServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSAppSyncServiceRolePolicy",
  ),
  aWSApplicationAutoScalingCustomResourcePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoScalingCustomResourcePolicy",
  ),
  aWSApplicationAutoscalingAppStreamFleetPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingAppStreamFleetPolicy",
  ),
  aWSApplicationAutoscalingCassandraTablePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingCassandraTablePolicy",
  ),
  aWSApplicationAutoscalingComprehendEndpointPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingComprehendEndpointPolicy",
  ),
  aWSApplicationAutoscalingDynamoDBTablePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingDynamoDBTablePolicy",
  ),
  aWSApplicationAutoscalingEC2SpotFleetRequestPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingEC2SpotFleetRequestPolicy",
  ),
  aWSApplicationAutoscalingECSServicePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingECSServicePolicy",
  ),
  aWSApplicationAutoscalingEMRInstanceGroupPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingEMRInstanceGroupPolicy",
  ),
  aWSApplicationAutoscalingElastiCacheRGPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingElastiCacheRGPolicy",
  ),
  aWSApplicationAutoscalingKafkaClusterPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingKafkaClusterPolicy",
  ),
  aWSApplicationAutoscalingLambdaConcurrencyPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingLambdaConcurrencyPolicy",
  ),
  aWSApplicationAutoscalingNeptuneClusterPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingNeptuneClusterPolicy",
  ),
  aWSApplicationAutoscalingRDSClusterPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingRDSClusterPolicy",
  ),
  aWSApplicationAutoscalingSageMakerEndpointPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingSageMakerEndpointPolicy",
  ),
  aWSApplicationDiscoveryAgentAccess(
    "arn:aws:iam::aws:policy/AWSApplicationDiscoveryAgentAccess",
  ),
  aWSApplicationDiscoveryAgentlessCollectorAccess(
    "arn:aws:iam::aws:policy/AWSApplicationDiscoveryAgentlessCollectorAccess",
  ),
  aWSApplicationDiscoveryServiceFullAccess(
    "arn:aws:iam::aws:policy/AWSApplicationDiscoveryServiceFullAccess",
  ),
  aWSApplicationMigrationAgentInstallationPolicy(
    "arn:aws:iam::aws:policy/AWSApplicationMigrationAgentInstallationPolicy",
  ),
  aWSApplicationMigrationAgentPolicy(
    "arn:aws:iam::aws:policy/AWSApplicationMigrationAgentPolicy",
  ),
  aWSApplicationMigrationAgentPolicyV2(
    "arn:aws:iam::aws:policy/service-role/AWSApplicationMigrationAgentPolicy_v2",
  ),
  aWSApplicationMigrationConversionServerPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSApplicationMigrationConversionServerPolicy",
  ),
  aWSApplicationMigrationEC2Access(
    "arn:aws:iam::aws:policy/AWSApplicationMigrationEC2Access",
  ),
  aWSApplicationMigrationFullAccess(
    "arn:aws:iam::aws:policy/AWSApplicationMigrationFullAccess",
  ),
  aWSApplicationMigrationMGHAccess(
    "arn:aws:iam::aws:policy/service-role/AWSApplicationMigrationMGHAccess",
  ),
  aWSApplicationMigrationReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSApplicationMigrationReadOnlyAccess",
  ),
  aWSApplicationMigrationReplicationServerPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSApplicationMigrationReplicationServerPolicy",
  ),
  aWSApplicationMigrationSSMAccess(
    "arn:aws:iam::aws:policy/AWSApplicationMigrationSSMAccess",
  ),
  aWSApplicationMigrationServiceEc2InstancePolicy(
    "arn:aws:iam::aws:policy/AWSApplicationMigrationServiceEc2InstancePolicy",
  ),
  aWSApplicationMigrationServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationMigrationServiceRolePolicy",
  ),
  aWSApplicationMigrationVCenterClientPolicy(
    "arn:aws:iam::aws:policy/AWSApplicationMigrationVCenterClientPolicy",
  ),
  aWSArtifactAccountSync(
    "arn:aws:iam::aws:policy/service-role/AWSArtifactAccountSync",
  ),
  aWSArtifactReportsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSArtifactReportsReadOnlyAccess",
  ),
  aWSArtifactServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSArtifactServiceRolePolicy",
  ),
  aWSAuditManagerAdministratorAccess(
    "arn:aws:iam::aws:policy/AWSAuditManagerAdministratorAccess",
  ),
  aWSAuditManagerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSAuditManagerServiceRolePolicy",
  ),
  aWSAutoScalingPlansEC2AutoScalingPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSAutoScalingPlansEC2AutoScalingPolicy",
  ),
  aWSBackupAuditAccess("arn:aws:iam::aws:policy/AWSBackupAuditAccess"),
  aWSBackupDataTransferAccess(
    "arn:aws:iam::aws:policy/AWSBackupDataTransferAccess",
  ),
  aWSBackupFullAccess("arn:aws:iam::aws:policy/AWSBackupFullAccess"),
  aWSBackupGatewayServiceRolePolicyForVirtualMachineMetadataSync(
    "arn:aws:iam::aws:policy/service-role/AWSBackupGatewayServiceRolePolicyForVirtualMachineMetadataSync",
  ),
  aWSBackupOperatorAccess("arn:aws:iam::aws:policy/AWSBackupOperatorAccess"),
  aWSBackupOrganizationAdminAccess(
    "arn:aws:iam::aws:policy/AWSBackupOrganizationAdminAccess",
  ),
  aWSBackupRestoreAccessForSAPHANA(
    "arn:aws:iam::aws:policy/AWSBackupRestoreAccessForSAPHANA",
  ),
  aWSBackupServiceLinkedRolePolicyForBackup(
    "arn:aws:iam::aws:policy/aws-service-role/AWSBackupServiceLinkedRolePolicyForBackup",
  ),
  aWSBackupServiceLinkedRolePolicyForBackupTest(
    "arn:aws:iam::aws:policy/aws-service-role/AWSBackupServiceLinkedRolePolicyForBackupTest",
  ),
  aWSBackupServiceRolePolicyForBackup(
    "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup",
  ),
  aWSBackupServiceRolePolicyForRestores(
    "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForRestores",
  ),
  aWSBackupServiceRolePolicyForS3Backup(
    "arn:aws:iam::aws:policy/AWSBackupServiceRolePolicyForS3Backup",
  ),
  aWSBackupServiceRolePolicyForS3Restore(
    "arn:aws:iam::aws:policy/AWSBackupServiceRolePolicyForS3Restore",
  ),
  aWSBatchFullAccess("arn:aws:iam::aws:policy/AWSBatchFullAccess"),
  aWSBatchServiceEventTargetRole(
    "arn:aws:iam::aws:policy/service-role/AWSBatchServiceEventTargetRole",
  ),
  aWSBatchServiceRole(
    "arn:aws:iam::aws:policy/service-role/AWSBatchServiceRole",
  ),
  aWSBillingConductorFullAccess(
    "arn:aws:iam::aws:policy/AWSBillingConductorFullAccess",
  ),
  aWSBillingConductorReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSBillingConductorReadOnlyAccess",
  ),
  aWSBillingReadOnlyAccess("arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"),
  aWSBudgetsActionsWithAWSResourceControlAccess(
    "arn:aws:iam::aws:policy/AWSBudgetsActionsWithAWSResourceControlAccess",
  ),
  aWSBudgetsActionsRolePolicyForResourceAdministrationWithSSM(
    "arn:aws:iam::aws:policy/AWSBudgetsActions_RolePolicyForResourceAdministrationWithSSM",
  ),
  aWSBudgetsReadOnlyAccess("arn:aws:iam::aws:policy/AWSBudgetsReadOnlyAccess"),
  aWSBugBustFullAccess("arn:aws:iam::aws:policy/AWSBugBustFullAccess"),
  aWSBugBustPlayerAccess("arn:aws:iam::aws:policy/AWSBugBustPlayerAccess"),
  aWSBugBustServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSBugBustServiceRolePolicy",
  ),
  aWSCertificateManagerFullAccess(
    "arn:aws:iam::aws:policy/AWSCertificateManagerFullAccess",
  ),
  aWSCertificateManagerPrivateCAAuditor(
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAAuditor",
  ),
  aWSCertificateManagerPrivateCAFullAccess(
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAFullAccess",
  ),
  aWSCertificateManagerPrivateCAPrivilegedUser(
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAPrivilegedUser",
  ),
  aWSCertificateManagerPrivateCAReadOnly(
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAReadOnly",
  ),
  aWSCertificateManagerPrivateCAUser(
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAUser",
  ),
  aWSCertificateManagerReadOnly(
    "arn:aws:iam::aws:policy/AWSCertificateManagerReadOnly",
  ),
  aWSChatbotServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSChatbotServiceLinkedRolePolicy",
  ),
  aWSCleanRoomsFullAccess("arn:aws:iam::aws:policy/AWSCleanRoomsFullAccess"),
  aWSCleanRoomsFullAccessNoQuerying(
    "arn:aws:iam::aws:policy/AWSCleanRoomsFullAccessNoQuerying",
  ),
  aWSCleanRoomsMLFullAccess(
    "arn:aws:iam::aws:policy/AWSCleanRoomsMLFullAccess",
  ),
  aWSCleanRoomsMLReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCleanRoomsMLReadOnlyAccess",
  ),
  aWSCleanRoomsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCleanRoomsReadOnlyAccess",
  ),
  aWSCloud9Administrator("arn:aws:iam::aws:policy/AWSCloud9Administrator"),
  aWSCloud9EnvironmentMember(
    "arn:aws:iam::aws:policy/AWSCloud9EnvironmentMember",
  ),
  aWSCloud9SSMInstanceProfile(
    "arn:aws:iam::aws:policy/AWSCloud9SSMInstanceProfile",
  ),
  aWSCloud9ServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSCloud9ServiceRolePolicy",
  ),
  aWSCloud9User("arn:aws:iam::aws:policy/AWSCloud9User"),
  aWSCloudFormationFullAccess(
    "arn:aws:iam::aws:policy/AWSCloudFormationFullAccess",
  ),
  aWSCloudFormationReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCloudFormationReadOnlyAccess",
  ),
  aWSCloudFrontLogger(
    "arn:aws:iam::aws:policy/aws-service-role/AWSCloudFrontLogger",
  ),
  aWSCloudHSMFullAccess("arn:aws:iam::aws:policy/AWSCloudHSMFullAccess"),
  aWSCloudHSMReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCloudHSMReadOnlyAccess",
  ),
  aWSCloudHSMRole("arn:aws:iam::aws:policy/service-role/AWSCloudHSMRole"),
  aWSCloudMapDiscoverInstanceAccess(
    "arn:aws:iam::aws:policy/AWSCloudMapDiscoverInstanceAccess",
  ),
  aWSCloudMapFullAccess("arn:aws:iam::aws:policy/AWSCloudMapFullAccess"),
  aWSCloudMapReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCloudMapReadOnlyAccess",
  ),
  aWSCloudMapRegisterInstanceAccess(
    "arn:aws:iam::aws:policy/AWSCloudMapRegisterInstanceAccess",
  ),
  aWSCloudShellFullAccess("arn:aws:iam::aws:policy/AWSCloudShellFullAccess"),
  cloudTrailFullAccess("arn:aws:iam::aws:policy/AWSCloudTrail_FullAccess"),
  cloudTrailReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCloudTrail_ReadOnlyAccess",
  ),
  aWSCloudWatchAlarmsActionSSMIncidentsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSCloudWatchAlarms_ActionSSMIncidentsServiceRolePolicy",
  ),
  aWSCodeArtifactAdminAccess(
    "arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess",
  ),
  aWSCodeArtifactReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCodeArtifactReadOnlyAccess",
  ),
  aWSCodeBuildAdminAccess("arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess"),
  aWSCodeBuildDeveloperAccess(
    "arn:aws:iam::aws:policy/AWSCodeBuildDeveloperAccess",
  ),
  aWSCodeBuildReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCodeBuildReadOnlyAccess",
  ),
  aWSCodeCommitFullAccess("arn:aws:iam::aws:policy/AWSCodeCommitFullAccess"),
  aWSCodeCommitPowerUser("arn:aws:iam::aws:policy/AWSCodeCommitPowerUser"),
  aWSCodeCommitReadOnly("arn:aws:iam::aws:policy/AWSCodeCommitReadOnly"),
  aWSCodeDeployDeployerAccess(
    "arn:aws:iam::aws:policy/AWSCodeDeployDeployerAccess",
  ),
  aWSCodeDeployFullAccess("arn:aws:iam::aws:policy/AWSCodeDeployFullAccess"),
  aWSCodeDeployReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCodeDeployReadOnlyAccess",
  ),
  aWSCodeDeployRole("arn:aws:iam::aws:policy/service-role/AWSCodeDeployRole"),
  aWSCodeDeployRoleForCloudFormation(
    "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRoleForCloudFormation",
  ),
  aWSCodeDeployRoleForECS("arn:aws:iam::aws:policy/AWSCodeDeployRoleForECS"),
  aWSCodeDeployRoleForECSLimited(
    "arn:aws:iam::aws:policy/AWSCodeDeployRoleForECSLimited",
  ),
  aWSCodeDeployRoleForLambda(
    "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRoleForLambda",
  ),
  aWSCodeDeployRoleForLambdaLimited(
    "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRoleForLambdaLimited",
  ),
  aWSCodePipelineApproverAccess(
    "arn:aws:iam::aws:policy/AWSCodePipelineApproverAccess",
  ),
  aWSCodePipelineCustomActionAccess(
    "arn:aws:iam::aws:policy/AWSCodePipelineCustomActionAccess",
  ),
  codePipelineFullAccess("arn:aws:iam::aws:policy/AWSCodePipeline_FullAccess"),
  codePipelineReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSCodePipeline_ReadOnlyAccess",
  ),
  aWSCodeStarFullAccess("arn:aws:iam::aws:policy/AWSCodeStarFullAccess"),
  aWSCodeStarNotificationsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSCodeStarNotificationsServiceRolePolicy",
  ),
  aWSCodeStarServiceRole(
    "arn:aws:iam::aws:policy/service-role/AWSCodeStarServiceRole",
  ),
  aWSConfigRole("arn:aws:iam::aws:policy/service-role/AWS_ConfigRole"),
  aWSCompromisedKeyQuarantine(
    "arn:aws:iam::aws:policy/AWSCompromisedKeyQuarantine",
  ),
  aWSCompromisedKeyQuarantineV2(
    "arn:aws:iam::aws:policy/AWSCompromisedKeyQuarantineV2",
  ),
  aWSConfigMultiAccountSetupPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSConfigMultiAccountSetupPolicy",
  ),
  aWSConfigRemediationServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSConfigRemediationServiceRolePolicy",
  ),
  aWSConfigRoleForOrganizations(
    "arn:aws:iam::aws:policy/service-role/AWSConfigRoleForOrganizations",
  ),
  aWSConfigRulesExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AWSConfigRulesExecutionRole",
  ),
  aWSConfigServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSConfigServiceRolePolicy",
  ),
  aWSConfigUserAccess("arn:aws:iam::aws:policy/AWSConfigUserAccess"),
  aWSConnector("arn:aws:iam::aws:policy/AWSConnector"),
  aWSControlTowerAccountServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSControlTowerAccountServiceRolePolicy",
  ),
  aWSControlTowerServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSControlTowerServiceRolePolicy",
  ),
  aWSCostAndUsageReportAutomationPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSCostAndUsageReportAutomationPolicy",
  ),
  aWSDMSFleetAdvisorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSDMSFleetAdvisorServiceRolePolicy",
  ),
  aWSDMSServerlessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSDMSServerlessServiceRolePolicy",
  ),
  aWSDataExchangeFullAccess(
    "arn:aws:iam::aws:policy/AWSDataExchangeFullAccess",
  ),
  aWSDataExchangeProviderFullAccess(
    "arn:aws:iam::aws:policy/AWSDataExchangeProviderFullAccess",
  ),
  aWSDataExchangeReadOnly("arn:aws:iam::aws:policy/AWSDataExchangeReadOnly"),
  aWSDataExchangeSubscriberFullAccess(
    "arn:aws:iam::aws:policy/AWSDataExchangeSubscriberFullAccess",
  ),
  aWSDataLifecycleManagerSSMFullAccess(
    "arn:aws:iam::aws:policy/service-role/AWSDataLifecycleManagerSSMFullAccess",
  ),
  aWSDataLifecycleManagerServiceRole(
    "arn:aws:iam::aws:policy/service-role/AWSDataLifecycleManagerServiceRole",
  ),
  aWSDataLifecycleManagerServiceRoleForAMIManagement(
    "arn:aws:iam::aws:policy/service-role/AWSDataLifecycleManagerServiceRoleForAMIManagement",
  ),
  aWSDataPipelineFullAccess(
    "arn:aws:iam::aws:policy/AWSDataPipeline_FullAccess",
  ),
  aWSDataPipelinePowerUser("arn:aws:iam::aws:policy/AWSDataPipeline_PowerUser"),
  aWSDataSyncDiscoveryServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSDataSyncDiscoveryServiceRolePolicy",
  ),
  aWSDataSyncFullAccess("arn:aws:iam::aws:policy/AWSDataSyncFullAccess"),
  aWSDataSyncReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSDataSyncReadOnlyAccess",
  ),
  aWSDeepLensLambdaFunctionAccessPolicy(
    "arn:aws:iam::aws:policy/AWSDeepLensLambdaFunctionAccessPolicy",
  ),
  aWSDeepLensServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSDeepLensServiceRolePolicy",
  ),
  aWSDeepRacerAccountAdminAccess(
    "arn:aws:iam::aws:policy/AWSDeepRacerAccountAdminAccess",
  ),
  aWSDeepRacerCloudFormationAccessPolicy(
    "arn:aws:iam::aws:policy/AWSDeepRacerCloudFormationAccessPolicy",
  ),
  aWSDeepRacerDefaultMultiUserAccess(
    "arn:aws:iam::aws:policy/AWSDeepRacerDefaultMultiUserAccess",
  ),
  aWSDeepRacerFullAccess("arn:aws:iam::aws:policy/AWSDeepRacerFullAccess"),
  aWSDeepRacerRoboMakerAccessPolicy(
    "arn:aws:iam::aws:policy/AWSDeepRacerRoboMakerAccessPolicy",
  ),
  aWSDeepRacerServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSDeepRacerServiceRolePolicy",
  ),
  aWSDenyAll("arn:aws:iam::aws:policy/AWSDenyAll"),
  aWSDeviceFarmFullAccess("arn:aws:iam::aws:policy/AWSDeviceFarmFullAccess"),
  aWSDeviceFarmServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSDeviceFarmServiceRolePolicy",
  ),
  aWSDeviceFarmTestGridServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSDeviceFarmTestGridServiceRolePolicy",
  ),
  aWSDirectConnectFullAccess(
    "arn:aws:iam::aws:policy/AWSDirectConnectFullAccess",
  ),
  aWSDirectConnectReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSDirectConnectReadOnlyAccess",
  ),
  aWSDirectConnectServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSDirectConnectServiceRolePolicy",
  ),
  aWSDirectoryServiceFullAccess(
    "arn:aws:iam::aws:policy/AWSDirectoryServiceFullAccess",
  ),
  aWSDirectoryServiceReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSDirectoryServiceReadOnlyAccess",
  ),
  aWSDiscoveryContinuousExportFirehosePolicy(
    "arn:aws:iam::aws:policy/AWSDiscoveryContinuousExportFirehosePolicy",
  ),
  aWSEC2CapacityReservationFleetRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSEC2CapacityReservationFleetRolePolicy",
  ),
  aWSEC2FleetServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSEC2FleetServiceRolePolicy",
  ),
  aWSEC2SpotFleetServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSEC2SpotFleetServiceRolePolicy",
  ),
  aWSEC2SpotServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSEC2SpotServiceRolePolicy",
  ),
  aWSECRPullThroughCacheServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSECRPullThroughCache_ServiceRolePolicy",
  ),
  aWSElasticBeanstalkCustomPlatformforEC2Role(
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkCustomPlatformforEC2Role",
  ),
  aWSElasticBeanstalkEnhancedHealth(
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkEnhancedHealth",
  ),
  aWSElasticBeanstalkMaintenance(
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticBeanstalkMaintenance",
  ),
  aWSElasticBeanstalkManagedUpdatesCustomerRolePolicy(
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkManagedUpdatesCustomerRolePolicy",
  ),
  aWSElasticBeanstalkManagedUpdatesServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticBeanstalkManagedUpdatesServiceRolePolicy",
  ),
  aWSElasticBeanstalkMulticontainerDocker(
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkMulticontainerDocker",
  ),
  aWSElasticBeanstalkReadOnly(
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkReadOnly",
  ),
  aWSElasticBeanstalkRoleCWL(
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleCWL",
  ),
  aWSElasticBeanstalkRoleCore(
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleCore",
  ),
  aWSElasticBeanstalkRoleECS(
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleECS",
  ),
  aWSElasticBeanstalkRoleRDS(
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleRDS",
  ),
  aWSElasticBeanstalkRoleSNS(
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleSNS",
  ),
  aWSElasticBeanstalkRoleWorkerTier(
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleWorkerTier",
  ),
  aWSElasticBeanstalkService(
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkService",
  ),
  aWSElasticBeanstalkServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticBeanstalkServiceRolePolicy",
  ),
  aWSElasticBeanstalkWebTier(
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkWebTier",
  ),
  aWSElasticBeanstalkWorkerTier(
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkWorkerTier",
  ),
  aWSElasticDisasterRecoveryAgentInstallationPolicy(
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryAgentInstallationPolicy",
  ),
  aWSElasticDisasterRecoveryAgentPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryAgentPolicy",
  ),
  aWSElasticDisasterRecoveryConsoleFullAccess(
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryConsoleFullAccess",
  ),
  aWSElasticDisasterRecoveryConsoleFullAccessV2(
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryConsoleFullAccess_v2",
  ),
  aWSElasticDisasterRecoveryConversionServerPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryConversionServerPolicy",
  ),
  aWSElasticDisasterRecoveryCrossAccountReplicationPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryCrossAccountReplicationPolicy",
  ),
  aWSElasticDisasterRecoveryEc2InstancePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryEc2InstancePolicy",
  ),
  aWSElasticDisasterRecoveryFailbackInstallationPolicy(
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryFailbackInstallationPolicy",
  ),
  aWSElasticDisasterRecoveryFailbackPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryFailbackPolicy",
  ),
  aWSElasticDisasterRecoveryLaunchActionsPolicy(
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryLaunchActionsPolicy",
  ),
  aWSElasticDisasterRecoveryNetworkReplicationPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryNetworkReplicationPolicy",
  ),
  aWSElasticDisasterRecoveryReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryReadOnlyAccess",
  ),
  aWSElasticDisasterRecoveryRecoveryInstancePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryRecoveryInstancePolicy",
  ),
  aWSElasticDisasterRecoveryReplicationServerPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryReplicationServerPolicy",
  ),
  aWSElasticDisasterRecoveryServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticDisasterRecoveryServiceRolePolicy",
  ),
  aWSElasticDisasterRecoveryStagingAccountPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryStagingAccountPolicy",
  ),
  aWSElasticDisasterRecoveryStagingAccountPolicyV2(
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryStagingAccountPolicy_v2",
  ),
  aWSElasticLoadBalancingClassicServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticLoadBalancingClassicServiceRolePolicy",
  ),
  aWSElasticLoadBalancingServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticLoadBalancingServiceRolePolicy",
  ),
  aWSElementalMediaConvertFullAccess(
    "arn:aws:iam::aws:policy/AWSElementalMediaConvertFullAccess",
  ),
  aWSElementalMediaConvertReadOnly(
    "arn:aws:iam::aws:policy/AWSElementalMediaConvertReadOnly",
  ),
  aWSElementalMediaLiveFullAccess(
    "arn:aws:iam::aws:policy/AWSElementalMediaLiveFullAccess",
  ),
  aWSElementalMediaLiveReadOnly(
    "arn:aws:iam::aws:policy/AWSElementalMediaLiveReadOnly",
  ),
  aWSElementalMediaPackageFullAccess(
    "arn:aws:iam::aws:policy/AWSElementalMediaPackageFullAccess",
  ),
  aWSElementalMediaPackageReadOnly(
    "arn:aws:iam::aws:policy/AWSElementalMediaPackageReadOnly",
  ),
  aWSElementalMediaPackageV2FullAccess(
    "arn:aws:iam::aws:policy/AWSElementalMediaPackageV2FullAccess",
  ),
  aWSElementalMediaPackageV2ReadOnly(
    "arn:aws:iam::aws:policy/AWSElementalMediaPackageV2ReadOnly",
  ),
  aWSElementalMediaStoreFullAccess(
    "arn:aws:iam::aws:policy/AWSElementalMediaStoreFullAccess",
  ),
  aWSElementalMediaStoreReadOnly(
    "arn:aws:iam::aws:policy/AWSElementalMediaStoreReadOnly",
  ),
  aWSElementalMediaTailorFullAccess(
    "arn:aws:iam::aws:policy/AWSElementalMediaTailorFullAccess",
  ),
  aWSElementalMediaTailorReadOnly(
    "arn:aws:iam::aws:policy/AWSElementalMediaTailorReadOnly",
  ),
  aWSEnhancedClassicNetworkingMangementPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSEnhancedClassicNetworkingMangementPolicy",
  ),
  aWSEntityResolutionConsoleFullAccess(
    "arn:aws:iam::aws:policy/AWSEntityResolutionConsoleFullAccess",
  ),
  aWSEntityResolutionConsoleReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSEntityResolutionConsoleReadOnlyAccess",
  ),
  aWSFMAdminFullAccess("arn:aws:iam::aws:policy/AWSFMAdminFullAccess"),
  aWSFMAdminReadOnlyAccess("arn:aws:iam::aws:policy/AWSFMAdminReadOnlyAccess"),
  aWSFMMemberReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSFMMemberReadOnlyAccess",
  ),
  aWSFaultInjectionSimulatorEC2Access(
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorEC2Access",
  ),
  aWSFaultInjectionSimulatorECSAccess(
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorECSAccess",
  ),
  aWSFaultInjectionSimulatorEKSAccess(
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorEKSAccess",
  ),
  aWSFaultInjectionSimulatorNetworkAccess(
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorNetworkAccess",
  ),
  aWSFaultInjectionSimulatorRDSAccess(
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorRDSAccess",
  ),
  aWSFaultInjectionSimulatorSSMAccess(
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorSSMAccess",
  ),
  aWSFinSpaceServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSFinSpaceServiceRolePolicy",
  ),
  aWSForWordPressPluginPolicy(
    "arn:aws:iam::aws:policy/AWSForWordPressPluginPolicy",
  ),
  aWSGitSyncServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSGitSyncServiceRolePolicy",
  ),
  aWSGlobalAcceleratorSLRPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSGlobalAcceleratorSLRPolicy",
  ),
  aWSGlueConsoleFullAccess("arn:aws:iam::aws:policy/AWSGlueConsoleFullAccess"),
  aWSGlueConsoleSageMakerNotebookFullAccess(
    "arn:aws:iam::aws:policy/AWSGlueConsoleSageMakerNotebookFullAccess",
  ),
  aWSGlueDataBrewServiceRole(
    "arn:aws:iam::aws:policy/service-role/AWSGlueDataBrewServiceRole",
  ),
  aWSGlueSchemaRegistryFullAccess(
    "arn:aws:iam::aws:policy/AWSGlueSchemaRegistryFullAccess",
  ),
  aWSGlueSchemaRegistryReadonlyAccess(
    "arn:aws:iam::aws:policy/AWSGlueSchemaRegistryReadonlyAccess",
  ),
  aWSGlueServiceNotebookRole(
    "arn:aws:iam::aws:policy/service-role/AWSGlueServiceNotebookRole",
  ),
  aWSGlueServiceRole("arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"),
  aWSGrafanaAccountAdministrator(
    "arn:aws:iam::aws:policy/AWSGrafanaAccountAdministrator",
  ),
  aWSGrafanaConsoleReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSGrafanaConsoleReadOnlyAccess",
  ),
  aWSGrafanaWorkspacePermissionManagement(
    "arn:aws:iam::aws:policy/AWSGrafanaWorkspacePermissionManagement",
  ),
  aWSGrafanaWorkspacePermissionManagementV2(
    "arn:aws:iam::aws:policy/AWSGrafanaWorkspacePermissionManagementV2",
  ),
  aWSGreengrassFullAccess("arn:aws:iam::aws:policy/AWSGreengrassFullAccess"),
  aWSGreengrassReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSGreengrassReadOnlyAccess",
  ),
  aWSGreengrassResourceAccessRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSGreengrassResourceAccessRolePolicy",
  ),
  aWSGroundStationAgentInstancePolicy(
    "arn:aws:iam::aws:policy/AWSGroundStationAgentInstancePolicy",
  ),
  aWSHealthFullAccess("arn:aws:iam::aws:policy/AWSHealthFullAccess"),
  aWSHealthImagingFullAccess(
    "arn:aws:iam::aws:policy/AWSHealthImagingFullAccess",
  ),
  aWSHealthImagingReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSHealthImagingReadOnlyAccess",
  ),
  aWSHealthEventProcessorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSHealth_EventProcessorServiceRolePolicy",
  ),
  aWSIAMIdentityCenterAllowListForIdentityContext(
    "arn:aws:iam::aws:policy/AWSIAMIdentityCenterAllowListForIdentityContext",
  ),
  aWSIPAMServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSIPAMServiceRolePolicy",
  ),
  aWSIQContractServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSIQContractServiceRolePolicy",
  ),
  aWSIQFullAccess("arn:aws:iam::aws:policy/AWSIQFullAccess"),
  aWSIQPermissionServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSIQPermissionServiceRolePolicy",
  ),
  aWSIdentitySyncFullAccess(
    "arn:aws:iam::aws:policy/AWSIdentitySyncFullAccess",
  ),
  aWSIdentitySyncReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSIdentitySyncReadOnlyAccess",
  ),
  aWSImageBuilderFullAccess(
    "arn:aws:iam::aws:policy/AWSImageBuilderFullAccess",
  ),
  aWSImageBuilderReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSImageBuilderReadOnlyAccess",
  ),
  aWSImportExportFullAccess(
    "arn:aws:iam::aws:policy/AWSImportExportFullAccess",
  ),
  aWSImportExportReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSImportExportReadOnlyAccess",
  ),
  aWSIncidentManagerIncidentAccessServiceRolePolicy(
    "arn:aws:iam::aws:policy/AWSIncidentManagerIncidentAccessServiceRolePolicy",
  ),
  aWSIncidentManagerResolverAccess(
    "arn:aws:iam::aws:policy/AWSIncidentManagerResolverAccess",
  ),
  aWSIncidentManagerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSIncidentManagerServiceRolePolicy",
  ),
  aWSIoT1ClickFullAccess("arn:aws:iam::aws:policy/AWSIoT1ClickFullAccess"),
  aWSIoT1ClickReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSIoT1ClickReadOnlyAccess",
  ),
  aWSIoTAnalyticsFullAccess(
    "arn:aws:iam::aws:policy/AWSIoTAnalyticsFullAccess",
  ),
  aWSIoTAnalyticsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSIoTAnalyticsReadOnlyAccess",
  ),
  aWSIoTConfigAccess("arn:aws:iam::aws:policy/AWSIoTConfigAccess"),
  aWSIoTConfigReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSIoTConfigReadOnlyAccess",
  ),
  aWSIoTDataAccess("arn:aws:iam::aws:policy/AWSIoTDataAccess"),
  aWSIoTDeviceDefenderAddThingsToThingGroupMitigationAction(
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderAddThingsToThingGroupMitigationAction",
  ),
  aWSIoTDeviceDefenderAudit(
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderAudit",
  ),
  aWSIoTDeviceDefenderEnableIoTLoggingMitigationAction(
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderEnableIoTLoggingMitigationAction",
  ),
  aWSIoTDeviceDefenderPublishFindingsToSNSMitigationAction(
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderPublishFindingsToSNSMitigationAction",
  ),
  aWSIoTDeviceDefenderReplaceDefaultPolicyMitigationAction(
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderReplaceDefaultPolicyMitigationAction",
  ),
  aWSIoTDeviceDefenderUpdateCACertMitigationAction(
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderUpdateCACertMitigationAction",
  ),
  aWSIoTDeviceDefenderUpdateDeviceCertMitigationAction(
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderUpdateDeviceCertMitigationAction",
  ),
  aWSIoTDeviceTesterForFreeRTOSFullAccess(
    "arn:aws:iam::aws:policy/AWSIoTDeviceTesterForFreeRTOSFullAccess",
  ),
  aWSIoTDeviceTesterForGreengrassFullAccess(
    "arn:aws:iam::aws:policy/AWSIoTDeviceTesterForGreengrassFullAccess",
  ),
  aWSIoTEventsFullAccess("arn:aws:iam::aws:policy/AWSIoTEventsFullAccess"),
  aWSIoTEventsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSIoTEventsReadOnlyAccess",
  ),
  aWSIoTFleetHubFederationAccess(
    "arn:aws:iam::aws:policy/service-role/AWSIoTFleetHubFederationAccess",
  ),
  aWSIoTFleetwiseServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSIoTFleetwiseServiceRolePolicy",
  ),
  aWSIoTFullAccess("arn:aws:iam::aws:policy/AWSIoTFullAccess"),
  aWSIoTLogging("arn:aws:iam::aws:policy/service-role/AWSIoTLogging"),
  aWSIoTOTAUpdate("arn:aws:iam::aws:policy/service-role/AWSIoTOTAUpdate"),
  aWSIoTRuleActions("arn:aws:iam::aws:policy/service-role/AWSIoTRuleActions"),
  aWSIoTSiteWiseConsoleFullAccess(
    "arn:aws:iam::aws:policy/AWSIoTSiteWiseConsoleFullAccess",
  ),
  aWSIoTSiteWiseFullAccess("arn:aws:iam::aws:policy/AWSIoTSiteWiseFullAccess"),
  aWSIoTSiteWiseMonitorPortalAccess(
    "arn:aws:iam::aws:policy/service-role/AWSIoTSiteWiseMonitorPortalAccess",
  ),
  aWSIoTSiteWiseMonitorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSIoTSiteWiseMonitorServiceRolePolicy",
  ),
  aWSIoTSiteWiseReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSIoTSiteWiseReadOnlyAccess",
  ),
  aWSIoTThingsRegistration(
    "arn:aws:iam::aws:policy/service-role/AWSIoTThingsRegistration",
  ),
  aWSIoTTwinMakerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSIoTTwinMakerServiceRolePolicy",
  ),
  aWSIoTWirelessDataAccess("arn:aws:iam::aws:policy/AWSIoTWirelessDataAccess"),
  aWSIoTWirelessFullAccess("arn:aws:iam::aws:policy/AWSIoTWirelessFullAccess"),
  aWSIoTWirelessFullPublishAccess(
    "arn:aws:iam::aws:policy/AWSIoTWirelessFullPublishAccess",
  ),
  aWSIoTWirelessGatewayCertManager(
    "arn:aws:iam::aws:policy/AWSIoTWirelessGatewayCertManager",
  ),
  aWSIoTWirelessLogging("arn:aws:iam::aws:policy/AWSIoTWirelessLogging"),
  aWSIoTWirelessReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSIoTWirelessReadOnlyAccess",
  ),
  aWSIotRoboRunnerFullAccess(
    "arn:aws:iam::aws:policy/AWSIotRoboRunnerFullAccess",
  ),
  aWSIotRoboRunnerReadOnly("arn:aws:iam::aws:policy/AWSIotRoboRunnerReadOnly"),
  aWSIotRoboRunnerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSIotRoboRunnerServiceRolePolicy",
  ),
  aWSKeyManagementServiceCustomKeyStoresServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSKeyManagementServiceCustomKeyStoresServiceRolePolicy",
  ),
  aWSKeyManagementServiceMultiRegionKeysServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSKeyManagementServiceMultiRegionKeysServiceRolePolicy",
  ),
  aWSKeyManagementServicePowerUser(
    "arn:aws:iam::aws:policy/AWSKeyManagementServicePowerUser",
  ),
  aWSLakeFormationCrossAccountManager(
    "arn:aws:iam::aws:policy/AWSLakeFormationCrossAccountManager",
  ),
  aWSLakeFormationDataAdmin(
    "arn:aws:iam::aws:policy/AWSLakeFormationDataAdmin",
  ),
  aWSLambdaBasicExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole",
  ),
  aWSLambdaDynamoDBExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AWSLambdaDynamoDBExecutionRole",
  ),
  aWSLambdaENIManagementAccess(
    "arn:aws:iam::aws:policy/service-role/AWSLambdaENIManagementAccess",
  ),
  aWSLambdaExecute("arn:aws:iam::aws:policy/AWSLambdaExecute"),
  lambdaFullAccess("arn:aws:iam::aws:policy/AWSLambda_FullAccess"),
  aWSLambdaInvocationDynamoDB(
    "arn:aws:iam::aws:policy/AWSLambdaInvocation-DynamoDB",
  ),
  aWSLambdaKinesisExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AWSLambdaKinesisExecutionRole",
  ),
  lambdaReadOnlyAccess("arn:aws:iam::aws:policy/AWSLambda_ReadOnlyAccess"),
  aWSLambdaMSKExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AWSLambdaMSKExecutionRole",
  ),
  aWSLambdaReplicator(
    "arn:aws:iam::aws:policy/aws-service-role/AWSLambdaReplicator",
  ),
  aWSLambdaRole("arn:aws:iam::aws:policy/service-role/AWSLambdaRole"),
  aWSLambdaSQSQueueExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AWSLambdaSQSQueueExecutionRole",
  ),
  aWSLambdaVPCAccessExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole",
  ),
  aWSLicenseManagerConsumptionPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSLicenseManagerConsumptionPolicy",
  ),
  aWSLicenseManagerLinuxSubscriptionsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerLinuxSubscriptionsServiceRolePolicy",
  ),
  aWSLicenseManagerMasterAccountRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerMasterAccountRolePolicy",
  ),
  aWSLicenseManagerMemberAccountRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerMemberAccountRolePolicy",
  ),
  aWSLicenseManagerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerServiceRolePolicy",
  ),
  aWSLicenseManagerUserSubscriptionsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerUserSubscriptionsServiceRolePolicy",
  ),
  aWSM2ServicePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSM2ServicePolicy",
  ),
  aWSMSKReplicatorExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AWSMSKReplicatorExecutionRole",
  ),
  aWSManagedServicesDeploymentToolkitPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSManagedServicesDeploymentToolkitPolicy",
  ),
  aWSManagedServicesContactsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSManagedServices_ContactsServiceRolePolicy",
  ),
  aWSManagedServicesDetectiveControlsConfigServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSManagedServices_DetectiveControlsConfig_ServiceRolePolicy",
  ),
  aWSManagedServicesEventsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSManagedServices_EventsServiceRolePolicy",
  ),
  aWSMarketplaceAmiIngestion(
    "arn:aws:iam::aws:policy/AWSMarketplaceAmiIngestion",
  ),
  aWSMarketplaceDeploymentServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMarketplaceDeploymentServiceRolePolicy",
  ),
  aWSMarketplaceFullAccess("arn:aws:iam::aws:policy/AWSMarketplaceFullAccess"),
  aWSMarketplaceGetEntitlements(
    "arn:aws:iam::aws:policy/AWSMarketplaceGetEntitlements",
  ),
  aWSMarketplaceImageBuildFullAccess(
    "arn:aws:iam::aws:policy/AWSMarketplaceImageBuildFullAccess",
  ),
  aWSMarketplaceLicenseManagementServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMarketplaceLicenseManagementServiceRolePolicy",
  ),
  aWSMarketplaceManageSubscriptions(
    "arn:aws:iam::aws:policy/AWSMarketplaceManageSubscriptions",
  ),
  aWSMarketplaceMeteringFullAccess(
    "arn:aws:iam::aws:policy/AWSMarketplaceMeteringFullAccess",
  ),
  aWSMarketplaceMeteringRegisterUsage(
    "arn:aws:iam::aws:policy/AWSMarketplaceMeteringRegisterUsage",
  ),
  aWSMarketplaceProcurementSystemAdminFullAccess(
    "arn:aws:iam::aws:policy/AWSMarketplaceProcurementSystemAdminFullAccess",
  ),
  aWSMarketplacePurchaseOrdersServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMarketplacePurchaseOrdersServiceRolePolicy",
  ),
  aWSMarketplaceReadonly("arn:aws:iam::aws:policy/AWSMarketplaceRead-only"),
  aWSMarketplaceResaleAuthorizationServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMarketplaceResaleAuthorizationServiceRolePolicy",
  ),
  aWSMarketplaceSellerFullAccess(
    "arn:aws:iam::aws:policy/AWSMarketplaceSellerFullAccess",
  ),
  aWSMarketplaceSellerProductsFullAccess(
    "arn:aws:iam::aws:policy/AWSMarketplaceSellerProductsFullAccess",
  ),
  aWSMarketplaceSellerProductsReadOnly(
    "arn:aws:iam::aws:policy/AWSMarketplaceSellerProductsReadOnly",
  ),
  aWSMediaConnectServicePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMediaConnectServicePolicy",
  ),
  aWSMediaTailorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMediaTailorServiceRolePolicy",
  ),
  aWSMigrationHubDMSAccess(
    "arn:aws:iam::aws:policy/service-role/AWSMigrationHubDMSAccess",
  ),
  aWSMigrationHubDiscoveryAccess(
    "arn:aws:iam::aws:policy/service-role/AWSMigrationHubDiscoveryAccess",
  ),
  aWSMigrationHubFullAccess(
    "arn:aws:iam::aws:policy/AWSMigrationHubFullAccess",
  ),
  aWSMigrationHubOrchestratorConsoleFullAccess(
    "arn:aws:iam::aws:policy/AWSMigrationHubOrchestratorConsoleFullAccess",
  ),
  aWSMigrationHubOrchestratorInstanceRolePolicy(
    "arn:aws:iam::aws:policy/AWSMigrationHubOrchestratorInstanceRolePolicy",
  ),
  aWSMigrationHubOrchestratorPlugin(
    "arn:aws:iam::aws:policy/AWSMigrationHubOrchestratorPlugin",
  ),
  aWSMigrationHubOrchestratorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMigrationHubOrchestratorServiceRolePolicy",
  ),
  aWSMigrationHubRefactorSpacesEnvironmentsWithoutBridgesFullAccess(
    "arn:aws:iam::aws:policy/AWSMigrationHubRefactorSpaces-EnvironmentsWithoutBridgesFullAccess",
  ),
  aWSMigrationHubRefactorSpacesSSMAutomationPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSMigrationHubRefactorSpaces-SSMAutomationPolicy",
  ),
  aWSMigrationHubRefactorSpacesFullAccess(
    "arn:aws:iam::aws:policy/AWSMigrationHubRefactorSpacesFullAccess",
  ),
  aWSMigrationHubRefactorSpacesServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMigrationHubRefactorSpacesServiceRolePolicy",
  ),
  aWSMigrationHubSMSAccess(
    "arn:aws:iam::aws:policy/service-role/AWSMigrationHubSMSAccess",
  ),
  aWSMigrationHubStrategyCollector(
    "arn:aws:iam::aws:policy/AWSMigrationHubStrategyCollector",
  ),
  aWSMigrationHubStrategyConsoleFullAccess(
    "arn:aws:iam::aws:policy/AWSMigrationHubStrategyConsoleFullAccess",
  ),
  aWSMigrationHubStrategyServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSMigrationHubStrategyServiceRolePolicy",
  ),
  aWSNetworkFirewallServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSNetworkFirewallServiceRolePolicy",
  ),
  aWSNetworkManagerCloudWANServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSNetworkManagerCloudWANServiceRolePolicy",
  ),
  aWSNetworkManagerFullAccess(
    "arn:aws:iam::aws:policy/AWSNetworkManagerFullAccess",
  ),
  aWSNetworkManagerReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSNetworkManagerReadOnlyAccess",
  ),
  aWSNetworkManagerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSNetworkManagerServiceRolePolicy",
  ),
  aWSOrganizationsFullAccess(
    "arn:aws:iam::aws:policy/AWSOrganizationsFullAccess",
  ),
  aWSOrganizationsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSOrganizationsReadOnlyAccess",
  ),
  aWSOrganizationsServiceTrustPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSOrganizationsServiceTrustPolicy",
  ),
  aWSOutpostsAuthorizeServerPolicy(
    "arn:aws:iam::aws:policy/AWSOutpostsAuthorizeServerPolicy",
  ),
  aWSOutpostsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSOutpostsServiceRolePolicy",
  ),
  aWSPanoramaApplianceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaApplianceRolePolicy",
  ),
  aWSPanoramaApplianceServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaApplianceServiceRolePolicy",
  ),
  aWSPanoramaFullAccess("arn:aws:iam::aws:policy/AWSPanoramaFullAccess"),
  aWSPanoramaGreengrassGroupRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaGreengrassGroupRolePolicy",
  ),
  aWSPanoramaSageMakerRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaSageMakerRolePolicy",
  ),
  aWSPanoramaServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSPanoramaServiceLinkedRolePolicy",
  ),
  aWSPanoramaServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaServiceRolePolicy",
  ),
  aWSPriceListServiceFullAccess(
    "arn:aws:iam::aws:policy/AWSPriceListServiceFullAccess",
  ),
  aWSPrivateCAAuditor("arn:aws:iam::aws:policy/AWSPrivateCAAuditor"),
  aWSPrivateCAFullAccess("arn:aws:iam::aws:policy/AWSPrivateCAFullAccess"),
  aWSPrivateCAPrivilegedUser(
    "arn:aws:iam::aws:policy/AWSPrivateCAPrivilegedUser",
  ),
  aWSPrivateCAReadOnly("arn:aws:iam::aws:policy/AWSPrivateCAReadOnly"),
  aWSPrivateCAUser("arn:aws:iam::aws:policy/AWSPrivateCAUser"),
  aWSPrivateMarketplaceAdminFullAccess(
    "arn:aws:iam::aws:policy/AWSPrivateMarketplaceAdminFullAccess",
  ),
  aWSPrivateMarketplaceRequests(
    "arn:aws:iam::aws:policy/AWSPrivateMarketplaceRequests",
  ),
  aWSPrivateNetworksServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSPrivateNetworksServiceRolePolicy",
  ),
  aWSProtonCodeBuildProvisioningBasicAccess(
    "arn:aws:iam::aws:policy/AWSProtonCodeBuildProvisioningBasicAccess",
  ),
  aWSProtonCodeBuildProvisioningServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSProtonCodeBuildProvisioningServiceRolePolicy",
  ),
  aWSProtonDeveloperAccess("arn:aws:iam::aws:policy/AWSProtonDeveloperAccess"),
  aWSProtonFullAccess("arn:aws:iam::aws:policy/AWSProtonFullAccess"),
  aWSProtonReadOnlyAccess("arn:aws:iam::aws:policy/AWSProtonReadOnlyAccess"),
  aWSProtonServiceGitSyncServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSProtonServiceGitSyncServiceRolePolicy",
  ),
  aWSProtonSyncServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSProtonSyncServiceRolePolicy",
  ),
  aWSPurchaseOrdersServiceRolePolicy(
    "arn:aws:iam::aws:policy/AWSPurchaseOrdersServiceRolePolicy",
  ),
  aWSQuickSightDescribeRDS(
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightDescribeRDS",
  ),
  aWSQuickSightDescribeRedshift(
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightDescribeRedshift",
  ),
  aWSQuickSightElasticsearchPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightElasticsearchPolicy",
  ),
  aWSQuickSightIoTAnalyticsAccess(
    "arn:aws:iam::aws:policy/AWSQuickSightIoTAnalyticsAccess",
  ),
  aWSQuickSightListIAM(
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightListIAM",
  ),
  aWSQuickSightSageMakerPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightSageMakerPolicy",
  ),
  aWSQuickSightTimestreamPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightTimestreamPolicy",
  ),
  aWSQuicksightAthenaAccess(
    "arn:aws:iam::aws:policy/service-role/AWSQuicksightAthenaAccess",
  ),
  aWSQuicksightOpenSearchPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSQuicksightOpenSearchPolicy",
  ),
  aWSReachabilityAnalyzerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSReachabilityAnalyzerServiceRolePolicy",
  ),
  aWSRefactoringToolkitFullAccess(
    "arn:aws:iam::aws:policy/AWSRefactoringToolkitFullAccess",
  ),
  aWSRefactoringToolkitSidecarPolicy(
    "arn:aws:iam::aws:policy/AWSRefactoringToolkitSidecarPolicy",
  ),
  aWSRepostSpaceSupportOperationsPolicy(
    "arn:aws:iam::aws:policy/AWSRepostSpaceSupportOperationsPolicy",
  ),
  aWSResilienceHubAsssessmentExecutionPolicy(
    "arn:aws:iam::aws:policy/AWSResilienceHubAsssessmentExecutionPolicy",
  ),
  aWSResourceAccessManagerFullAccess(
    "arn:aws:iam::aws:policy/AWSResourceAccessManagerFullAccess",
  ),
  aWSResourceAccessManagerReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSResourceAccessManagerReadOnlyAccess",
  ),
  aWSResourceAccessManagerResourceShareParticipantAccess(
    "arn:aws:iam::aws:policy/AWSResourceAccessManagerResourceShareParticipantAccess",
  ),
  aWSResourceAccessManagerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSResourceAccessManagerServiceRolePolicy",
  ),
  aWSResourceExplorerFullAccess(
    "arn:aws:iam::aws:policy/AWSResourceExplorerFullAccess",
  ),
  aWSResourceExplorerOrganizationsAccess(
    "arn:aws:iam::aws:policy/AWSResourceExplorerOrganizationsAccess",
  ),
  aWSResourceExplorerReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSResourceExplorerReadOnlyAccess",
  ),
  aWSResourceExplorerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSResourceExplorerServiceRolePolicy",
  ),
  aWSResourceGroupsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSResourceGroupsReadOnlyAccess",
  ),
  aWSRoboMakerReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSRoboMakerReadOnlyAccess",
  ),
  aWSRoboMakerServicePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSRoboMakerServicePolicy",
  ),
  aWSRoboMakerServiceRolePolicy(
    "arn:aws:iam::aws:policy/AWSRoboMakerServiceRolePolicy",
  ),
  aWSRoboMakerFullAccess("arn:aws:iam::aws:policy/AWSRoboMaker_FullAccess"),
  aWSRolesAnywhereServicePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSRolesAnywhereServicePolicy",
  ),
  aWSS3OnOutpostsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSS3OnOutpostsServiceRolePolicy",
  ),
  aWSSSMForSAPServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSSSMForSAPServiceLinkedRolePolicy",
  ),
  aWSSSMOpsInsightsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSSSMOpsInsightsServiceRolePolicy",
  ),
  aWSSSODirectoryAdministrator(
    "arn:aws:iam::aws:policy/AWSSSODirectoryAdministrator",
  ),
  aWSSSODirectoryReadOnly("arn:aws:iam::aws:policy/AWSSSODirectoryReadOnly"),
  aWSSSOMasterAccountAdministrator(
    "arn:aws:iam::aws:policy/AWSSSOMasterAccountAdministrator",
  ),
  aWSSSOMemberAccountAdministrator(
    "arn:aws:iam::aws:policy/AWSSSOMemberAccountAdministrator",
  ),
  aWSSSOReadOnly("arn:aws:iam::aws:policy/AWSSSOReadOnly"),
  aWSSSOServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSSSOServiceRolePolicy",
  ),
  aWSSavingsPlansFullAccess(
    "arn:aws:iam::aws:policy/AWSSavingsPlansFullAccess",
  ),
  aWSSavingsPlansReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSSavingsPlansReadOnlyAccess",
  ),
  aWSSecurityHubFullAccess("arn:aws:iam::aws:policy/AWSSecurityHubFullAccess"),
  aWSSecurityHubOrganizationsAccess(
    "arn:aws:iam::aws:policy/AWSSecurityHubOrganizationsAccess",
  ),
  aWSSecurityHubReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSSecurityHubReadOnlyAccess",
  ),
  aWSSecurityHubServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSSecurityHubServiceRolePolicy",
  ),
  aWSServiceCatalogAdminFullAccess(
    "arn:aws:iam::aws:policy/AWSServiceCatalogAdminFullAccess",
  ),
  aWSServiceCatalogAdminReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSServiceCatalogAdminReadOnlyAccess",
  ),
  aWSServiceCatalogAppRegistryFullAccess(
    "arn:aws:iam::aws:policy/AWSServiceCatalogAppRegistryFullAccess",
  ),
  aWSServiceCatalogAppRegistryReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSServiceCatalogAppRegistryReadOnlyAccess",
  ),
  aWSServiceCatalogAppRegistryServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceCatalogAppRegistryServiceRolePolicy",
  ),
  aWSServiceCatalogEndUserFullAccess(
    "arn:aws:iam::aws:policy/AWSServiceCatalogEndUserFullAccess",
  ),
  aWSServiceCatalogEndUserReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSServiceCatalogEndUserReadOnlyAccess",
  ),
  aWSServiceCatalogOrgsDataSyncServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceCatalogOrgsDataSyncServiceRolePolicy",
  ),
  aWSServiceCatalogSyncServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceCatalogSyncServiceRolePolicy",
  ),
  aWSServiceRoleForAmazonEKSNodegroup(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForAmazonEKSNodegroup",
  ),
  aWSServiceRoleForCloudWatchAlarmsActionSSMServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCloudWatchAlarmsActionSSMServiceRolePolicy",
  ),
  aWSServiceRoleForCloudWatchMetricsDbPerfInsightsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCloudWatchMetrics_DbPerfInsightsServiceRolePolicy",
  ),
  aWSServiceRoleForCodeGuruProfiler(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCodeGuru-Profiler",
  ),
  aWSServiceRoleForCodeWhispererPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCodeWhispererPolicy",
  ),
  aWSServiceRoleForEC2ScheduledInstances(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForEC2ScheduledInstances",
  ),
  aWSServiceRoleForGroundStationDataflowEndpointGroupPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForGroundStationDataflowEndpointGroupPolicy",
  ),
  aWSServiceRoleForImageBuilder(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForImageBuilder",
  ),
  aWSServiceRoleForIoTSiteWise(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForIoTSiteWise",
  ),
  aWSServiceRoleForLogDeliveryPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForLogDeliveryPolicy",
  ),
  aWSServiceRoleForMonitronPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForMonitronPolicy",
  ),
  aWSServiceRoleForNeptuneGraphPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForNeptuneGraphPolicy",
  ),
  aWSServiceRoleForPrivateMarketplaceAdminPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForPrivateMarketplaceAdminPolicy",
  ),
  aWSServiceRoleForSMS(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForSMS",
  ),
  aWSServiceRolePolicyForBackupReports(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRolePolicyForBackupReports",
  ),
  aWSServiceRolePolicyForBackupRestoreTesting(
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRolePolicyForBackupRestoreTesting",
  ),
  aWSShieldDRTAccessPolicy(
    "arn:aws:iam::aws:policy/service-role/AWSShieldDRTAccessPolicy",
  ),
  aWSShieldServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSShieldServiceRolePolicy",
  ),
  aWSStepFunctionsConsoleFullAccess(
    "arn:aws:iam::aws:policy/AWSStepFunctionsConsoleFullAccess",
  ),
  aWSStepFunctionsFullAccess(
    "arn:aws:iam::aws:policy/AWSStepFunctionsFullAccess",
  ),
  aWSStepFunctionsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSStepFunctionsReadOnlyAccess",
  ),
  aWSStorageGatewayFullAccess(
    "arn:aws:iam::aws:policy/AWSStorageGatewayFullAccess",
  ),
  aWSStorageGatewayReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSStorageGatewayReadOnlyAccess",
  ),
  aWSStorageGatewayServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSStorageGatewayServiceRolePolicy",
  ),
  aWSSupplyChainFederationAdminAccess(
    "arn:aws:iam::aws:policy/service-role/AWSSupplyChainFederationAdminAccess",
  ),
  aWSSupportAccess("arn:aws:iam::aws:policy/AWSSupportAccess"),
  aWSSupportAppFullAccess("arn:aws:iam::aws:policy/AWSSupportAppFullAccess"),
  aWSSupportAppReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSSupportAppReadOnlyAccess",
  ),
  aWSSupportPlansFullAccess(
    "arn:aws:iam::aws:policy/AWSSupportPlansFullAccess",
  ),
  aWSSupportPlansReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSSupportPlansReadOnlyAccess",
  ),
  aWSSupportServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSSupportServiceRolePolicy",
  ),
  aWSSystemsManagerAccountDiscoveryServicePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSSystemsManagerAccountDiscoveryServicePolicy",
  ),
  aWSSystemsManagerChangeManagementServicePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSSystemsManagerChangeManagementServicePolicy",
  ),
  aWSSystemsManagerForSAPFullAccess(
    "arn:aws:iam::aws:policy/AWSSystemsManagerForSAPFullAccess",
  ),
  aWSSystemsManagerForSAPReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSSystemsManagerForSAPReadOnlyAccess",
  ),
  aWSSystemsManagerOpsDataSyncServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSSystemsManagerOpsDataSyncServiceRolePolicy",
  ),
  aWSThinkboxAWSPortalAdminPolicy(
    "arn:aws:iam::aws:policy/AWSThinkboxAWSPortalAdminPolicy",
  ),
  aWSThinkboxAWSPortalGatewayPolicy(
    "arn:aws:iam::aws:policy/AWSThinkboxAWSPortalGatewayPolicy",
  ),
  aWSThinkboxAWSPortalWorkerPolicy(
    "arn:aws:iam::aws:policy/AWSThinkboxAWSPortalWorkerPolicy",
  ),
  aWSThinkboxAssetServerPolicy(
    "arn:aws:iam::aws:policy/AWSThinkboxAssetServerPolicy",
  ),
  aWSThinkboxDeadlineResourceTrackerAccessPolicy(
    "arn:aws:iam::aws:policy/AWSThinkboxDeadlineResourceTrackerAccessPolicy",
  ),
  aWSThinkboxDeadlineResourceTrackerAdminPolicy(
    "arn:aws:iam::aws:policy/AWSThinkboxDeadlineResourceTrackerAdminPolicy",
  ),
  aWSThinkboxDeadlineSpotEventPluginAdminPolicy(
    "arn:aws:iam::aws:policy/AWSThinkboxDeadlineSpotEventPluginAdminPolicy",
  ),
  aWSThinkboxDeadlineSpotEventPluginWorkerPolicy(
    "arn:aws:iam::aws:policy/AWSThinkboxDeadlineSpotEventPluginWorkerPolicy",
  ),
  aWSTransferConsoleFullAccess(
    "arn:aws:iam::aws:policy/AWSTransferConsoleFullAccess",
  ),
  aWSTransferFullAccess("arn:aws:iam::aws:policy/AWSTransferFullAccess"),
  aWSTransferLoggingAccess(
    "arn:aws:iam::aws:policy/service-role/AWSTransferLoggingAccess",
  ),
  aWSTransferReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSTransferReadOnlyAccess",
  ),
  aWSTrustedAdvisorPriorityFullAccess(
    "arn:aws:iam::aws:policy/AWSTrustedAdvisorPriorityFullAccess",
  ),
  aWSTrustedAdvisorPriorityReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSTrustedAdvisorPriorityReadOnlyAccess",
  ),
  aWSTrustedAdvisorReportingServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSTrustedAdvisorReportingServiceRolePolicy",
  ),
  aWSTrustedAdvisorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSTrustedAdvisorServiceRolePolicy",
  ),
  aWSUserNotificationsServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSUserNotificationsServiceLinkedRolePolicy",
  ),
  aWSVPCS2SVpnServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSVPCS2SVpnServiceRolePolicy",
  ),
  aWSVPCTransitGatewayServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSVPCTransitGatewayServiceRolePolicy",
  ),
  aWSVPCVerifiedAccessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSVPCVerifiedAccessServiceRolePolicy",
  ),
  aWSVendorInsightsAssessorFullAccess(
    "arn:aws:iam::aws:policy/AWSVendorInsightsAssessorFullAccess",
  ),
  aWSVendorInsightsAssessorReadOnly(
    "arn:aws:iam::aws:policy/AWSVendorInsightsAssessorReadOnly",
  ),
  aWSVendorInsightsVendorFullAccess(
    "arn:aws:iam::aws:policy/AWSVendorInsightsVendorFullAccess",
  ),
  aWSVendorInsightsVendorReadOnly(
    "arn:aws:iam::aws:policy/AWSVendorInsightsVendorReadOnly",
  ),
  aWSVpcLatticeServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSVpcLatticeServiceRolePolicy",
  ),
  aWSWAFConsoleFullAccess("arn:aws:iam::aws:policy/AWSWAFConsoleFullAccess"),
  aWSWAFConsoleReadOnlyAccess(
    "arn:aws:iam::aws:policy/AWSWAFConsoleReadOnlyAccess",
  ),
  aWSWAFFullAccess("arn:aws:iam::aws:policy/AWSWAFFullAccess"),
  aWSWAFReadOnlyAccess("arn:aws:iam::aws:policy/AWSWAFReadOnlyAccess"),
  aWSWellArchitectedDiscoveryServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSWellArchitectedDiscoveryServiceRolePolicy",
  ),
  aWSWellArchitectedOrganizationsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSWellArchitectedOrganizationsServiceRolePolicy",
  ),
  aWSWickrFullAccess("arn:aws:iam::aws:policy/AWSWickrFullAccess"),
  aWSXRayDaemonWriteAccess("arn:aws:iam::aws:policy/AWSXRayDaemonWriteAccess"),
  aWSXrayCrossAccountSharingConfiguration(
    "arn:aws:iam::aws:policy/AWSXrayCrossAccountSharingConfiguration",
  ),
  aWSXrayFullAccess("arn:aws:iam::aws:policy/AWSXrayFullAccess"),
  aWSXrayReadOnlyAccess("arn:aws:iam::aws:policy/AWSXrayReadOnlyAccess"),
  aWSXrayWriteOnlyAccess("arn:aws:iam::aws:policy/AWSXrayWriteOnlyAccess"),
  aWSZonalAutoshiftPracticeRunSLRPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AWSZonalAutoshiftPracticeRunSLRPolicy",
  ),
  aWSrePostPrivateCloudWatchAccess(
    "arn:aws:iam::aws:policy/aws-service-role/AWSrePostPrivateCloudWatchAccess",
  ),
  accessAnalyzerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AccessAnalyzerServiceRolePolicy",
  ),
  administratorAccess("arn:aws:iam::aws:policy/AdministratorAccess"),
  administratorAccessAWSElasticBeanstalk(
    "arn:aws:iam::aws:policy/AdministratorAccess-AWSElasticBeanstalk",
  ),
  administratorAccessAmplify(
    "arn:aws:iam::aws:policy/AdministratorAccess-Amplify",
  ),
  alexaForBusinessDeviceSetup(
    "arn:aws:iam::aws:policy/AlexaForBusinessDeviceSetup",
  ),
  alexaForBusinessFullAccess(
    "arn:aws:iam::aws:policy/AlexaForBusinessFullAccess",
  ),
  alexaForBusinessGatewayExecution(
    "arn:aws:iam::aws:policy/AlexaForBusinessGatewayExecution",
  ),
  alexaForBusinessLifesizeDelegatedAccessPolicy(
    "arn:aws:iam::aws:policy/AlexaForBusinessLifesizeDelegatedAccessPolicy",
  ),
  alexaForBusinessNetworkProfileServicePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AlexaForBusinessNetworkProfileServicePolicy",
  ),
  alexaForBusinessPolyDelegatedAccessPolicy(
    "arn:aws:iam::aws:policy/AlexaForBusinessPolyDelegatedAccessPolicy",
  ),
  alexaForBusinessReadOnlyAccess(
    "arn:aws:iam::aws:policy/AlexaForBusinessReadOnlyAccess",
  ),
  amazonAPIGatewayAdministrator(
    "arn:aws:iam::aws:policy/AmazonAPIGatewayAdministrator",
  ),
  amazonAPIGatewayInvokeFullAccess(
    "arn:aws:iam::aws:policy/AmazonAPIGatewayInvokeFullAccess",
  ),
  amazonAPIGatewayPushToCloudWatchLogs(
    "arn:aws:iam::aws:policy/service-role/AmazonAPIGatewayPushToCloudWatchLogs",
  ),
  amazonAppFlowFullAccess("arn:aws:iam::aws:policy/AmazonAppFlowFullAccess"),
  amazonAppFlowReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonAppFlowReadOnlyAccess",
  ),
  amazonAppStreamFullAccess(
    "arn:aws:iam::aws:policy/AmazonAppStreamFullAccess",
  ),
  amazonAppStreamPCAAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonAppStreamPCAAccess",
  ),
  amazonAppStreamReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonAppStreamReadOnlyAccess",
  ),
  amazonAppStreamServiceAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonAppStreamServiceAccess",
  ),
  amazonAthenaFullAccess("arn:aws:iam::aws:policy/AmazonAthenaFullAccess"),
  amazonAugmentedAIFullAccess(
    "arn:aws:iam::aws:policy/AmazonAugmentedAIFullAccess",
  ),
  amazonAugmentedAIHumanLoopFullAccess(
    "arn:aws:iam::aws:policy/AmazonAugmentedAIHumanLoopFullAccess",
  ),
  amazonAugmentedAIIntegratedAPIAccess(
    "arn:aws:iam::aws:policy/AmazonAugmentedAIIntegratedAPIAccess",
  ),
  amazonBedrockFullAccess("arn:aws:iam::aws:policy/AmazonBedrockFullAccess"),
  amazonBedrockReadOnly("arn:aws:iam::aws:policy/AmazonBedrockReadOnly"),
  amazonBraketFullAccess("arn:aws:iam::aws:policy/AmazonBraketFullAccess"),
  amazonBraketJobsExecutionPolicy(
    "arn:aws:iam::aws:policy/AmazonBraketJobsExecutionPolicy",
  ),
  amazonBraketServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonBraketServiceRolePolicy",
  ),
  amazonCloudDirectoryFullAccess(
    "arn:aws:iam::aws:policy/AmazonCloudDirectoryFullAccess",
  ),
  amazonCloudDirectoryReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonCloudDirectoryReadOnlyAccess",
  ),
  amazonCloudWatchEvidentlyFullAccess(
    "arn:aws:iam::aws:policy/AmazonCloudWatchEvidentlyFullAccess",
  ),
  amazonCloudWatchEvidentlyReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonCloudWatchEvidentlyReadOnlyAccess",
  ),
  amazonCloudWatchEvidentlyServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCloudWatchEvidentlyServiceRolePolicy",
  ),
  amazonCloudWatchRUMFullAccess(
    "arn:aws:iam::aws:policy/AmazonCloudWatchRUMFullAccess",
  ),
  amazonCloudWatchRUMReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonCloudWatchRUMReadOnlyAccess",
  ),
  amazonCloudWatchRUMServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCloudWatchRUMServiceRolePolicy",
  ),
  amazonCodeCatalystFullAccess(
    "arn:aws:iam::aws:policy/AmazonCodeCatalystFullAccess",
  ),
  amazonCodeCatalystReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonCodeCatalystReadOnlyAccess",
  ),
  amazonCodeCatalystSupportAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonCodeCatalystSupportAccess",
  ),
  amazonCodeGuruProfilerAgentAccess(
    "arn:aws:iam::aws:policy/AmazonCodeGuruProfilerAgentAccess",
  ),
  amazonCodeGuruProfilerFullAccess(
    "arn:aws:iam::aws:policy/AmazonCodeGuruProfilerFullAccess",
  ),
  amazonCodeGuruProfilerReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonCodeGuruProfilerReadOnlyAccess",
  ),
  amazonCodeGuruReviewerFullAccess(
    "arn:aws:iam::aws:policy/AmazonCodeGuruReviewerFullAccess",
  ),
  amazonCodeGuruReviewerReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonCodeGuruReviewerReadOnlyAccess",
  ),
  amazonCodeGuruReviewerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCodeGuruReviewerServiceRolePolicy",
  ),
  amazonCodeGuruSecurityFullAccess(
    "arn:aws:iam::aws:policy/AmazonCodeGuruSecurityFullAccess",
  ),
  amazonCodeGuruSecurityScanAccess(
    "arn:aws:iam::aws:policy/AmazonCodeGuruSecurityScanAccess",
  ),
  amazonCognitoDeveloperAuthenticatedIdentities(
    "arn:aws:iam::aws:policy/AmazonCognitoDeveloperAuthenticatedIdentities",
  ),
  amazonCognitoIdpEmailServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCognitoIdpEmailServiceRolePolicy",
  ),
  amazonCognitoIdpServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCognitoIdpServiceRolePolicy",
  ),
  amazonCognitoPowerUser("arn:aws:iam::aws:policy/AmazonCognitoPowerUser"),
  amazonCognitoReadOnly("arn:aws:iam::aws:policy/AmazonCognitoReadOnly"),
  amazonCognitoUnAuthedIdentitiesSessionPolicy(
    "arn:aws:iam::aws:policy/AmazonCognitoUnAuthedIdentitiesSessionPolicy",
  ),
  amazonCognitoUnauthenticatedIdentities(
    "arn:aws:iam::aws:policy/AmazonCognitoUnauthenticatedIdentities",
  ),
  amazonConnectCampaignsServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonConnectCampaignsServiceLinkedRolePolicy",
  ),
  amazonConnectReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonConnectReadOnlyAccess",
  ),
  amazonConnectServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonConnectServiceLinkedRolePolicy",
  ),
  amazonConnectSynchronizationServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonConnectSynchronizationServiceRolePolicy",
  ),
  amazonConnectVoiceIDFullAccess(
    "arn:aws:iam::aws:policy/AmazonConnectVoiceIDFullAccess",
  ),
  amazonConnectFullAccess("arn:aws:iam::aws:policy/AmazonConnect_FullAccess"),
  amazonDMSCloudWatchLogsRole(
    "arn:aws:iam::aws:policy/service-role/AmazonDMSCloudWatchLogsRole",
  ),
  amazonDMSRedshiftS3Role(
    "arn:aws:iam::aws:policy/service-role/AmazonDMSRedshiftS3Role",
  ),
  amazonDMSVPCManagementRole(
    "arn:aws:iam::aws:policy/service-role/AmazonDMSVPCManagementRole",
  ),
  amazonDRSVPCManagement("arn:aws:iam::aws:policy/AmazonDRSVPCManagement"),
  amazonDataZoneDomainExecutionRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonDataZoneDomainExecutionRolePolicy",
  ),
  amazonDataZoneEnvironmentRolePermissionsBoundary(
    "arn:aws:iam::aws:policy/AmazonDataZoneEnvironmentRolePermissionsBoundary",
  ),
  amazonDataZoneFullAccess("arn:aws:iam::aws:policy/AmazonDataZoneFullAccess"),
  amazonDataZoneFullUserAccess(
    "arn:aws:iam::aws:policy/AmazonDataZoneFullUserAccess",
  ),
  amazonDataZoneGlueManageAccessRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonDataZoneGlueManageAccessRolePolicy",
  ),
  amazonDataZoneRedshiftGlueProvisioningPolicy(
    "arn:aws:iam::aws:policy/AmazonDataZoneRedshiftGlueProvisioningPolicy",
  ),
  amazonDataZoneRedshiftManageAccessRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonDataZoneRedshiftManageAccessRolePolicy",
  ),
  amazonDetectiveFullAccess(
    "arn:aws:iam::aws:policy/AmazonDetectiveFullAccess",
  ),
  amazonDetectiveInvestigatorAccess(
    "arn:aws:iam::aws:policy/AmazonDetectiveInvestigatorAccess",
  ),
  amazonDetectiveMemberAccess(
    "arn:aws:iam::aws:policy/AmazonDetectiveMemberAccess",
  ),
  amazonDetectiveOrganizationsAccess(
    "arn:aws:iam::aws:policy/AmazonDetectiveOrganizationsAccess",
  ),
  amazonDetectiveServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonDetectiveServiceLinkedRolePolicy",
  ),
  amazonDevOpsGuruConsoleFullAccess(
    "arn:aws:iam::aws:policy/AmazonDevOpsGuruConsoleFullAccess",
  ),
  amazonDevOpsGuruFullAccess(
    "arn:aws:iam::aws:policy/AmazonDevOpsGuruFullAccess",
  ),
  amazonDevOpsGuruOrganizationsAccess(
    "arn:aws:iam::aws:policy/AmazonDevOpsGuruOrganizationsAccess",
  ),
  amazonDevOpsGuruReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonDevOpsGuruReadOnlyAccess",
  ),
  amazonDevOpsGuruServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonDevOpsGuruServiceRolePolicy",
  ),
  amazonDocDBElasticServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonDocDB-ElasticServiceRolePolicy",
  ),
  amazonDocDBConsoleFullAccess(
    "arn:aws:iam::aws:policy/AmazonDocDBConsoleFullAccess",
  ),
  amazonDocDBElasticFullAccess(
    "arn:aws:iam::aws:policy/AmazonDocDBElasticFullAccess",
  ),
  amazonDocDBElasticReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonDocDBElasticReadOnlyAccess",
  ),
  amazonDocDBFullAccess("arn:aws:iam::aws:policy/AmazonDocDBFullAccess"),
  amazonDocDBReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonDocDBReadOnlyAccess",
  ),
  amazonDynamoDBFullAccess("arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess"),
  amazonDynamoDBFullAccesswithDataPipeline(
    "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccesswithDataPipeline",
  ),
  amazonDynamoDBReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonDynamoDBReadOnlyAccess",
  ),
  amazonEBSCSIDriverPolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy",
  ),
  amazonEC2ContainerRegistryFullAccess(
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess",
  ),
  amazonEC2ContainerRegistryPowerUser(
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser",
  ),
  amazonEC2ContainerRegistryReadOnly(
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly",
  ),
  amazonEC2ContainerServiceAutoscaleRole(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceAutoscaleRole",
  ),
  amazonEC2ContainerServiceEventsRole(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceEventsRole",
  ),
  amazonEC2ContainerServiceRole(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceRole",
  ),
  amazonEC2ContainerServiceforEC2Role(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceforEC2Role",
  ),
  amazonEC2FullAccess("arn:aws:iam::aws:policy/AmazonEC2FullAccess"),
  amazonEC2ReadOnlyAccess("arn:aws:iam::aws:policy/AmazonEC2ReadOnlyAccess"),
  amazonEC2RolePolicyForLaunchWizard(
    "arn:aws:iam::aws:policy/AmazonEC2RolePolicyForLaunchWizard",
  ),
  amazonEC2RoleforAWSCodeDeploy(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforAWSCodeDeploy",
  ),
  amazonEC2RoleforAWSCodeDeployLimited(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforAWSCodeDeployLimited",
  ),
  amazonEC2RoleforDataPipelineRole(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforDataPipelineRole",
  ),
  amazonEC2RoleforSSM(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforSSM",
  ),
  amazonEC2SpotFleetAutoscaleRole(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2SpotFleetAutoscaleRole",
  ),
  amazonEC2SpotFleetTaggingRole(
    "arn:aws:iam::aws:policy/service-role/AmazonEC2SpotFleetTaggingRole",
  ),
  amazonECSFullAccess("arn:aws:iam::aws:policy/AmazonECS_FullAccess"),
  amazonECSInfrastructureRolePolicyForServiceConnectTransportLayerSecurity(
    "arn:aws:iam::aws:policy/service-role/AmazonECSInfrastructureRolePolicyForServiceConnectTransportLayerSecurity",
  ),
  amazonECSInfrastructureRolePolicyForVolumes(
    "arn:aws:iam::aws:policy/service-role/AmazonECSInfrastructureRolePolicyForVolumes",
  ),
  amazonECSServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonECSServiceRolePolicy",
  ),
  amazonECSTaskExecutionRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy",
  ),
  amazonEFSCSIDriverPolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonEFSCSIDriverPolicy",
  ),
  amazonEKSClusterPolicy("arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"),
  amazonEKSConnectorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSConnectorServiceRolePolicy",
  ),
  amazonEKSFargatePodExecutionRolePolicy(
    "arn:aws:iam::aws:policy/AmazonEKSFargatePodExecutionRolePolicy",
  ),
  amazonEKSForFargateServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSForFargateServiceRolePolicy",
  ),
  amazonEKSLocalOutpostClusterPolicy(
    "arn:aws:iam::aws:policy/AmazonEKSLocalOutpostClusterPolicy",
  ),
  amazonEKSLocalOutpostServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSLocalOutpostServiceRolePolicy",
  ),
  amazonEKSServicePolicy("arn:aws:iam::aws:policy/AmazonEKSServicePolicy"),
  amazonEKSServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSServiceRolePolicy",
  ),
  amazonEKSVPCResourceController(
    "arn:aws:iam::aws:policy/AmazonEKSVPCResourceController",
  ),
  amazonEKSWorkerNodePolicy(
    "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy",
  ),
  amazonEKSCNIPolicy("arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"),
  amazonEMRCleanupPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEMRCleanupPolicy",
  ),
  amazonEMRContainersServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEMRContainersServiceRolePolicy",
  ),
  amazonEMRFullAccessPolicyV2(
    "arn:aws:iam::aws:policy/AmazonEMRFullAccessPolicy_v2",
  ),
  amazonEMRReadOnlyAccessPolicyV2(
    "arn:aws:iam::aws:policy/AmazonEMRReadOnlyAccessPolicy_v2",
  ),
  amazonEMRServerlessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEMRServerlessServiceRolePolicy",
  ),
  amazonEMRServicePolicyV2(
    "arn:aws:iam::aws:policy/service-role/AmazonEMRServicePolicy_v2",
  ),
  amazonESCognitoAccess("arn:aws:iam::aws:policy/AmazonESCognitoAccess"),
  amazonESFullAccess("arn:aws:iam::aws:policy/AmazonESFullAccess"),
  amazonESReadOnlyAccess("arn:aws:iam::aws:policy/AmazonESReadOnlyAccess"),
  amazonElastiCacheFullAccess(
    "arn:aws:iam::aws:policy/AmazonElastiCacheFullAccess",
  ),
  amazonElastiCacheReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonElastiCacheReadOnlyAccess",
  ),
  amazonElasticContainerRegistryPublicFullAccess(
    "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicFullAccess",
  ),
  amazonElasticContainerRegistryPublicPowerUser(
    "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicPowerUser",
  ),
  amazonElasticContainerRegistryPublicReadOnly(
    "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicReadOnly",
  ),
  amazonElasticFileSystemClientFullAccess(
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemClientFullAccess",
  ),
  amazonElasticFileSystemClientReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemClientReadOnlyAccess",
  ),
  amazonElasticFileSystemClientReadWriteAccess(
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemClientReadWriteAccess",
  ),
  amazonElasticFileSystemFullAccess(
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemFullAccess",
  ),
  amazonElasticFileSystemReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemReadOnlyAccess",
  ),
  amazonElasticFileSystemServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonElasticFileSystemServiceRolePolicy",
  ),
  amazonElasticFileSystemsUtils(
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemsUtils",
  ),
  amazonElasticMapReduceEditorsRole(
    "arn:aws:iam::aws:policy/service-role/AmazonElasticMapReduceEditorsRole",
  ),
  amazonElasticMapReduceFullAccess(
    "arn:aws:iam::aws:policy/AmazonElasticMapReduceFullAccess",
  ),
  amazonElasticMapReducePlacementGroupPolicy(
    "arn:aws:iam::aws:policy/AmazonElasticMapReducePlacementGroupPolicy",
  ),
  amazonElasticMapReduceReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonElasticMapReduceReadOnlyAccess",
  ),
  amazonElasticMapReduceRole(
    "arn:aws:iam::aws:policy/service-role/AmazonElasticMapReduceRole",
  ),
  amazonElasticMapReduceforAutoScalingRole(
    "arn:aws:iam::aws:policy/service-role/AmazonElasticMapReduceforAutoScalingRole",
  ),
  amazonElasticMapReduceforEC2Role(
    "arn:aws:iam::aws:policy/service-role/AmazonElasticMapReduceforEC2Role",
  ),
  amazonElasticTranscoderRole(
    "arn:aws:iam::aws:policy/service-role/AmazonElasticTranscoderRole",
  ),
  elasticTranscoderFullAccess(
    "arn:aws:iam::aws:policy/AmazonElasticTranscoder_FullAccess",
  ),
  elasticTranscoderJobsSubmitter(
    "arn:aws:iam::aws:policy/AmazonElasticTranscoder_JobsSubmitter",
  ),
  elasticTranscoderReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonElasticTranscoder_ReadOnlyAccess",
  ),
  amazonElasticsearchServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonElasticsearchServiceRolePolicy",
  ),
  amazonEventBridgeApiDestinationsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEventBridgeApiDestinationsServiceRolePolicy",
  ),
  amazonEventBridgeFullAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess",
  ),
  amazonEventBridgePipesFullAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgePipesFullAccess",
  ),
  amazonEventBridgePipesOperatorAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgePipesOperatorAccess",
  ),
  amazonEventBridgePipesReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgePipesReadOnlyAccess",
  ),
  amazonEventBridgeReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgeReadOnlyAccess",
  ),
  amazonEventBridgeSchedulerFullAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgeSchedulerFullAccess",
  ),
  amazonEventBridgeSchedulerReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgeSchedulerReadOnlyAccess",
  ),
  amazonEventBridgeSchemasFullAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgeSchemasFullAccess",
  ),
  amazonEventBridgeSchemasReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonEventBridgeSchemasReadOnlyAccess",
  ),
  amazonEventBridgeSchemasServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEventBridgeSchemasServiceRolePolicy",
  ),
  amazonFISServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonFISServiceRolePolicy",
  ),
  amazonFSxConsoleFullAccess(
    "arn:aws:iam::aws:policy/AmazonFSxConsoleFullAccess",
  ),
  amazonFSxConsoleReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonFSxConsoleReadOnlyAccess",
  ),
  amazonFSxFullAccess("arn:aws:iam::aws:policy/AmazonFSxFullAccess"),
  amazonFSxReadOnlyAccess("arn:aws:iam::aws:policy/AmazonFSxReadOnlyAccess"),
  amazonFSxServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonFSxServiceRolePolicy",
  ),
  amazonForecastFullAccess("arn:aws:iam::aws:policy/AmazonForecastFullAccess"),
  amazonFraudDetectorFullAccessPolicy(
    "arn:aws:iam::aws:policy/AmazonFraudDetectorFullAccessPolicy",
  ),
  amazonFreeRTOSFullAccess("arn:aws:iam::aws:policy/AmazonFreeRTOSFullAccess"),
  amazonFreeRTOSOTAUpdate(
    "arn:aws:iam::aws:policy/service-role/AmazonFreeRTOSOTAUpdate",
  ),
  amazonGlacierFullAccess("arn:aws:iam::aws:policy/AmazonGlacierFullAccess"),
  amazonGlacierReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonGlacierReadOnlyAccess",
  ),
  amazonGrafanaAthenaAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonGrafanaAthenaAccess",
  ),
  amazonGrafanaCloudWatchAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonGrafanaCloudWatchAccess",
  ),
  amazonGrafanaRedshiftAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonGrafanaRedshiftAccess",
  ),
  amazonGrafanaServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonGrafanaServiceLinkedRolePolicy",
  ),
  amazonGuardDutyFullAccess(
    "arn:aws:iam::aws:policy/AmazonGuardDutyFullAccess",
  ),
  amazonGuardDutyMalwareProtectionServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonGuardDutyMalwareProtectionServiceRolePolicy",
  ),
  amazonGuardDutyReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonGuardDutyReadOnlyAccess",
  ),
  amazonGuardDutyServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonGuardDutyServiceRolePolicy",
  ),
  amazonHealthLakeFullAccess(
    "arn:aws:iam::aws:policy/AmazonHealthLakeFullAccess",
  ),
  amazonHealthLakeReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonHealthLakeReadOnlyAccess",
  ),
  amazonHoneycodeFullAccess(
    "arn:aws:iam::aws:policy/AmazonHoneycodeFullAccess",
  ),
  amazonHoneycodeReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonHoneycodeReadOnlyAccess",
  ),
  amazonHoneycodeServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonHoneycodeServiceRolePolicy",
  ),
  amazonHoneycodeTeamAssociationFullAccess(
    "arn:aws:iam::aws:policy/AmazonHoneycodeTeamAssociationFullAccess",
  ),
  amazonHoneycodeTeamAssociationReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonHoneycodeTeamAssociationReadOnlyAccess",
  ),
  amazonHoneycodeWorkbookFullAccess(
    "arn:aws:iam::aws:policy/AmazonHoneycodeWorkbookFullAccess",
  ),
  amazonHoneycodeWorkbookReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonHoneycodeWorkbookReadOnlyAccess",
  ),
  amazonInspector2AgentlessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonInspector2AgentlessServiceRolePolicy",
  ),
  amazonInspector2FullAccess(
    "arn:aws:iam::aws:policy/AmazonInspector2FullAccess",
  ),
  amazonInspector2ManagedCisPolicy(
    "arn:aws:iam::aws:policy/AmazonInspector2ManagedCisPolicy",
  ),
  amazonInspector2ReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonInspector2ReadOnlyAccess",
  ),
  amazonInspector2ServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonInspector2ServiceRolePolicy",
  ),
  amazonInspectorFullAccess(
    "arn:aws:iam::aws:policy/AmazonInspectorFullAccess",
  ),
  amazonInspectorReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonInspectorReadOnlyAccess",
  ),
  amazonInspectorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonInspectorServiceRolePolicy",
  ),
  amazonKendraFullAccess("arn:aws:iam::aws:policy/AmazonKendraFullAccess"),
  amazonKendraReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonKendraReadOnlyAccess",
  ),
  amazonKeyspacesFullAccess(
    "arn:aws:iam::aws:policy/AmazonKeyspacesFullAccess",
  ),
  amazonKeyspacesReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonKeyspacesReadOnlyAccess",
  ),
  amazonKeyspacesReadOnlyAccessV2(
    "arn:aws:iam::aws:policy/AmazonKeyspacesReadOnlyAccess_v2",
  ),
  amazonKinesisAnalyticsFullAccess(
    "arn:aws:iam::aws:policy/AmazonKinesisAnalyticsFullAccess",
  ),
  amazonKinesisAnalyticsReadOnly(
    "arn:aws:iam::aws:policy/AmazonKinesisAnalyticsReadOnly",
  ),
  amazonKinesisFirehoseFullAccess(
    "arn:aws:iam::aws:policy/AmazonKinesisFirehoseFullAccess",
  ),
  amazonKinesisFirehoseReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonKinesisFirehoseReadOnlyAccess",
  ),
  amazonKinesisFullAccess("arn:aws:iam::aws:policy/AmazonKinesisFullAccess"),
  amazonKinesisReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonKinesisReadOnlyAccess",
  ),
  amazonKinesisVideoStreamsFullAccess(
    "arn:aws:iam::aws:policy/AmazonKinesisVideoStreamsFullAccess",
  ),
  amazonKinesisVideoStreamsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonKinesisVideoStreamsReadOnlyAccess",
  ),
  amazonLaunchWizardFullAccessV2(
    "arn:aws:iam::aws:policy/AmazonLaunchWizardFullAccessV2",
  ),
  amazonLexChannelsAccess(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonLexChannelsAccess",
  ),
  amazonLexFullAccess("arn:aws:iam::aws:policy/AmazonLexFullAccess"),
  amazonLexReadOnly("arn:aws:iam::aws:policy/AmazonLexReadOnly"),
  amazonLexReplicationPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonLexReplicationPolicy",
  ),
  amazonLexRunBotsOnly("arn:aws:iam::aws:policy/AmazonLexRunBotsOnly"),
  amazonLexV2BotPolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonLexV2BotPolicy",
  ),
  amazonLookoutEquipmentFullAccess(
    "arn:aws:iam::aws:policy/AmazonLookoutEquipmentFullAccess",
  ),
  amazonLookoutEquipmentReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonLookoutEquipmentReadOnlyAccess",
  ),
  amazonLookoutMetricsFullAccess(
    "arn:aws:iam::aws:policy/AmazonLookoutMetricsFullAccess",
  ),
  amazonLookoutMetricsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonLookoutMetricsReadOnlyAccess",
  ),
  amazonLookoutVisionConsoleFullAccess(
    "arn:aws:iam::aws:policy/AmazonLookoutVisionConsoleFullAccess",
  ),
  amazonLookoutVisionConsoleReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonLookoutVisionConsoleReadOnlyAccess",
  ),
  amazonLookoutVisionFullAccess(
    "arn:aws:iam::aws:policy/AmazonLookoutVisionFullAccess",
  ),
  amazonLookoutVisionReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonLookoutVisionReadOnlyAccess",
  ),
  amazonMCSFullAccess("arn:aws:iam::aws:policy/AmazonMCSFullAccess"),
  amazonMCSReadOnlyAccess("arn:aws:iam::aws:policy/AmazonMCSReadOnlyAccess"),
  amazonMQApiFullAccess("arn:aws:iam::aws:policy/AmazonMQApiFullAccess"),
  amazonMQApiReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMQApiReadOnlyAccess",
  ),
  amazonMQFullAccess("arn:aws:iam::aws:policy/AmazonMQFullAccess"),
  amazonMQReadOnlyAccess("arn:aws:iam::aws:policy/AmazonMQReadOnlyAccess"),
  amazonMQServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonMQServiceRolePolicy",
  ),
  amazonMSKConnectReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMSKConnectReadOnlyAccess",
  ),
  amazonMSKFullAccess("arn:aws:iam::aws:policy/AmazonMSKFullAccess"),
  amazonMSKReadOnlyAccess("arn:aws:iam::aws:policy/AmazonMSKReadOnlyAccess"),
  amazonMWAAServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonMWAAServiceRolePolicy",
  ),
  amazonMachineLearningBatchPredictionsAccess(
    "arn:aws:iam::aws:policy/AmazonMachineLearningBatchPredictionsAccess",
  ),
  amazonMachineLearningCreateOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMachineLearningCreateOnlyAccess",
  ),
  amazonMachineLearningFullAccess(
    "arn:aws:iam::aws:policy/AmazonMachineLearningFullAccess",
  ),
  amazonMachineLearningManageRealTimeEndpointOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMachineLearningManageRealTimeEndpointOnlyAccess",
  ),
  amazonMachineLearningReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMachineLearningReadOnlyAccess",
  ),
  amazonMachineLearningRealTimePredictionOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMachineLearningRealTimePredictionOnlyAccess",
  ),
  amazonMachineLearningRoleforRedshiftDataSourceV3(
    "arn:aws:iam::aws:policy/service-role/AmazonMachineLearningRoleforRedshiftDataSourceV3",
  ),
  amazonMacieFullAccess("arn:aws:iam::aws:policy/AmazonMacieFullAccess"),
  amazonMacieHandshakeRole(
    "arn:aws:iam::aws:policy/service-role/AmazonMacieHandshakeRole",
  ),
  amazonMacieReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMacieReadOnlyAccess",
  ),
  amazonMacieServiceRole(
    "arn:aws:iam::aws:policy/service-role/AmazonMacieServiceRole",
  ),
  amazonMacieServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonMacieServiceRolePolicy",
  ),
  amazonManagedBlockchainConsoleFullAccess(
    "arn:aws:iam::aws:policy/AmazonManagedBlockchainConsoleFullAccess",
  ),
  amazonManagedBlockchainFullAccess(
    "arn:aws:iam::aws:policy/AmazonManagedBlockchainFullAccess",
  ),
  amazonManagedBlockchainReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonManagedBlockchainReadOnlyAccess",
  ),
  amazonManagedBlockchainServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonManagedBlockchainServiceRolePolicy",
  ),
  amazonMechanicalTurkFullAccess(
    "arn:aws:iam::aws:policy/AmazonMechanicalTurkFullAccess",
  ),
  amazonMechanicalTurkReadOnly(
    "arn:aws:iam::aws:policy/AmazonMechanicalTurkReadOnly",
  ),
  amazonMemoryDBFullAccess("arn:aws:iam::aws:policy/AmazonMemoryDBFullAccess"),
  amazonMemoryDBReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMemoryDBReadOnlyAccess",
  ),
  amazonMobileAnalyticsFinancialReportAccess(
    "arn:aws:iam::aws:policy/AmazonMobileAnalyticsFinancialReportAccess",
  ),
  amazonMobileAnalyticsFullAccess(
    "arn:aws:iam::aws:policy/AmazonMobileAnalyticsFullAccess",
  ),
  amazonMobileAnalyticsNonfinancialReportAccess(
    "arn:aws:iam::aws:policy/AmazonMobileAnalyticsNon-financialReportAccess",
  ),
  amazonMobileAnalyticsWriteOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonMobileAnalyticsWriteOnlyAccess",
  ),
  amazonMonitronFullAccess("arn:aws:iam::aws:policy/AmazonMonitronFullAccess"),
  amazonNimbleStudioLaunchProfileWorker(
    "arn:aws:iam::aws:policy/AmazonNimbleStudio-LaunchProfileWorker",
  ),
  amazonNimbleStudioStudioAdmin(
    "arn:aws:iam::aws:policy/AmazonNimbleStudio-StudioAdmin",
  ),
  amazonNimbleStudioStudioUser(
    "arn:aws:iam::aws:policy/AmazonNimbleStudio-StudioUser",
  ),
  amazonOmicsFullAccess("arn:aws:iam::aws:policy/AmazonOmicsFullAccess"),
  amazonOmicsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonOmicsReadOnlyAccess",
  ),
  amazonOneEnterpriseFullAccess(
    "arn:aws:iam::aws:policy/AmazonOneEnterpriseFullAccess",
  ),
  amazonOneEnterpriseInstallerAccess(
    "arn:aws:iam::aws:policy/AmazonOneEnterpriseInstallerAccess",
  ),
  amazonOneEnterpriseReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonOneEnterpriseReadOnlyAccess",
  ),
  amazonOpenSearchDashboardsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonOpenSearchDashboardsServiceRolePolicy",
  ),
  amazonOpenSearchIngestionFullAccess(
    "arn:aws:iam::aws:policy/AmazonOpenSearchIngestionFullAccess",
  ),
  amazonOpenSearchIngestionReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonOpenSearchIngestionReadOnlyAccess",
  ),
  amazonOpenSearchIngestionServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonOpenSearchIngestionServiceRolePolicy",
  ),
  amazonOpenSearchServerlessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonOpenSearchServerlessServiceRolePolicy",
  ),
  amazonOpenSearchServiceCognitoAccess(
    "arn:aws:iam::aws:policy/AmazonOpenSearchServiceCognitoAccess",
  ),
  amazonOpenSearchServiceFullAccess(
    "arn:aws:iam::aws:policy/AmazonOpenSearchServiceFullAccess",
  ),
  amazonOpenSearchServiceReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonOpenSearchServiceReadOnlyAccess",
  ),
  amazonOpenSearchServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonOpenSearchServiceRolePolicy",
  ),
  amazonPersonalizeFullAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonPersonalizeFullAccess",
  ),
  amazonPollyFullAccess("arn:aws:iam::aws:policy/AmazonPollyFullAccess"),
  amazonPollyReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonPollyReadOnlyAccess",
  ),
  amazonPrometheusConsoleFullAccess(
    "arn:aws:iam::aws:policy/AmazonPrometheusConsoleFullAccess",
  ),
  amazonPrometheusFullAccess(
    "arn:aws:iam::aws:policy/AmazonPrometheusFullAccess",
  ),
  amazonPrometheusQueryAccess(
    "arn:aws:iam::aws:policy/AmazonPrometheusQueryAccess",
  ),
  amazonPrometheusRemoteWriteAccess(
    "arn:aws:iam::aws:policy/AmazonPrometheusRemoteWriteAccess",
  ),
  amazonPrometheusScraperServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonPrometheusScraperServiceRolePolicy",
  ),
  amazonQFullAccess("arn:aws:iam::aws:policy/AmazonQFullAccess"),
  amazonQLDBConsoleFullAccess(
    "arn:aws:iam::aws:policy/AmazonQLDBConsoleFullAccess",
  ),
  amazonQLDBFullAccess("arn:aws:iam::aws:policy/AmazonQLDBFullAccess"),
  amazonQLDBReadOnly("arn:aws:iam::aws:policy/AmazonQLDBReadOnly"),
  amazonRDSBetaServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSBetaServiceRolePolicy",
  ),
  amazonRDSCustomInstanceProfileRolePolicy(
    "arn:aws:iam::aws:policy/AmazonRDSCustomInstanceProfileRolePolicy",
  ),
  amazonRDSCustomPreviewServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSCustomPreviewServiceRolePolicy",
  ),
  amazonRDSCustomServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSCustomServiceRolePolicy",
  ),
  amazonRDSDataFullAccess("arn:aws:iam::aws:policy/AmazonRDSDataFullAccess"),
  amazonRDSDirectoryServiceAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonRDSDirectoryServiceAccess",
  ),
  amazonRDSEnhancedMonitoringRole(
    "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole",
  ),
  amazonRDSFullAccess("arn:aws:iam::aws:policy/AmazonRDSFullAccess"),
  amazonRDSPerformanceInsightsFullAccess(
    "arn:aws:iam::aws:policy/AmazonRDSPerformanceInsightsFullAccess",
  ),
  amazonRDSPerformanceInsightsReadOnly(
    "arn:aws:iam::aws:policy/AmazonRDSPerformanceInsightsReadOnly",
  ),
  amazonRDSPreviewServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSPreviewServiceRolePolicy",
  ),
  amazonRDSReadOnlyAccess("arn:aws:iam::aws:policy/AmazonRDSReadOnlyAccess"),
  amazonRDSServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSServiceRolePolicy",
  ),
  amazonRedshiftAllCommandsFullAccess(
    "arn:aws:iam::aws:policy/AmazonRedshiftAllCommandsFullAccess",
  ),
  amazonRedshiftDataFullAccess(
    "arn:aws:iam::aws:policy/AmazonRedshiftDataFullAccess",
  ),
  amazonRedshiftFullAccess("arn:aws:iam::aws:policy/AmazonRedshiftFullAccess"),
  amazonRedshiftQueryEditor(
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditor",
  ),
  amazonRedshiftQueryEditorV2FullAccess(
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditorV2FullAccess",
  ),
  amazonRedshiftQueryEditorV2NoSharing(
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditorV2NoSharing",
  ),
  amazonRedshiftQueryEditorV2ReadSharing(
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditorV2ReadSharing",
  ),
  amazonRedshiftQueryEditorV2ReadWriteSharing(
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditorV2ReadWriteSharing",
  ),
  amazonRedshiftReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRedshiftReadOnlyAccess",
  ),
  amazonRedshiftServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRedshiftServiceLinkedRolePolicy",
  ),
  amazonRekognitionCustomLabelsFullAccess(
    "arn:aws:iam::aws:policy/AmazonRekognitionCustomLabelsFullAccess",
  ),
  amazonRekognitionFullAccess(
    "arn:aws:iam::aws:policy/AmazonRekognitionFullAccess",
  ),
  amazonRekognitionReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRekognitionReadOnlyAccess",
  ),
  amazonRekognitionServiceRole(
    "arn:aws:iam::aws:policy/service-role/AmazonRekognitionServiceRole",
  ),
  amazonRoute53AutoNamingFullAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53AutoNamingFullAccess",
  ),
  amazonRoute53AutoNamingReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53AutoNamingReadOnlyAccess",
  ),
  amazonRoute53AutoNamingRegistrantAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53AutoNamingRegistrantAccess",
  ),
  amazonRoute53DomainsFullAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53DomainsFullAccess",
  ),
  amazonRoute53DomainsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53DomainsReadOnlyAccess",
  ),
  amazonRoute53FullAccess("arn:aws:iam::aws:policy/AmazonRoute53FullAccess"),
  amazonRoute53ReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53ReadOnlyAccess",
  ),
  amazonRoute53RecoveryClusterFullAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryClusterFullAccess",
  ),
  amazonRoute53RecoveryClusterReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryClusterReadOnlyAccess",
  ),
  amazonRoute53RecoveryControlConfigFullAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryControlConfigFullAccess",
  ),
  amazonRoute53RecoveryControlConfigReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryControlConfigReadOnlyAccess",
  ),
  amazonRoute53RecoveryReadinessFullAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryReadinessFullAccess",
  ),
  amazonRoute53RecoveryReadinessReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryReadinessReadOnlyAccess",
  ),
  amazonRoute53ResolverFullAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53ResolverFullAccess",
  ),
  amazonRoute53ResolverReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonRoute53ResolverReadOnlyAccess",
  ),
  amazonS3FullAccess("arn:aws:iam::aws:policy/AmazonS3FullAccess"),
  amazonS3ObjectLambdaExecutionRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonS3ObjectLambdaExecutionRolePolicy",
  ),
  amazonS3OutpostsFullAccess(
    "arn:aws:iam::aws:policy/AmazonS3OutpostsFullAccess",
  ),
  amazonS3OutpostsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonS3OutpostsReadOnlyAccess",
  ),
  amazonS3ReadOnlyAccess("arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"),
  amazonSESFullAccess("arn:aws:iam::aws:policy/AmazonSESFullAccess"),
  amazonSESReadOnlyAccess("arn:aws:iam::aws:policy/AmazonSESReadOnlyAccess"),
  amazonSNSFullAccess("arn:aws:iam::aws:policy/AmazonSNSFullAccess"),
  amazonSNSReadOnlyAccess("arn:aws:iam::aws:policy/AmazonSNSReadOnlyAccess"),
  amazonSNSRole("arn:aws:iam::aws:policy/service-role/AmazonSNSRole"),
  amazonSQSFullAccess("arn:aws:iam::aws:policy/AmazonSQSFullAccess"),
  amazonSQSReadOnlyAccess("arn:aws:iam::aws:policy/AmazonSQSReadOnlyAccess"),
  amazonSSMAutomationApproverAccess(
    "arn:aws:iam::aws:policy/AmazonSSMAutomationApproverAccess",
  ),
  amazonSSMAutomationRole(
    "arn:aws:iam::aws:policy/service-role/AmazonSSMAutomationRole",
  ),
  amazonSSMDirectoryServiceAccess(
    "arn:aws:iam::aws:policy/AmazonSSMDirectoryServiceAccess",
  ),
  amazonSSMFullAccess("arn:aws:iam::aws:policy/AmazonSSMFullAccess"),
  amazonSSMMaintenanceWindowRole(
    "arn:aws:iam::aws:policy/service-role/AmazonSSMMaintenanceWindowRole",
  ),
  amazonSSMManagedEC2InstanceDefaultPolicy(
    "arn:aws:iam::aws:policy/AmazonSSMManagedEC2InstanceDefaultPolicy",
  ),
  amazonSSMManagedInstanceCore(
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
  ),
  amazonSSMPatchAssociation(
    "arn:aws:iam::aws:policy/AmazonSSMPatchAssociation",
  ),
  amazonSSMReadOnlyAccess("arn:aws:iam::aws:policy/AmazonSSMReadOnlyAccess"),
  amazonSSMServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonSSMServiceRolePolicy",
  ),
  amazonSageMakerAdminServiceCatalogProductsServiceRolePolicy(
    "arn:aws:iam::aws:policy/AmazonSageMakerAdmin-ServiceCatalogProductsServiceRolePolicy",
  ),
  amazonSageMakerCanvasAIServicesAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerCanvasAIServicesAccess",
  ),
  amazonSageMakerCanvasBedrockAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerCanvasBedrockAccess",
  ),
  amazonSageMakerCanvasDataPrepFullAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerCanvasDataPrepFullAccess",
  ),
  amazonSageMakerCanvasDirectDeployAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerCanvasDirectDeployAccess",
  ),
  amazonSageMakerCanvasForecastAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerCanvasForecastAccess",
  ),
  amazonSageMakerCanvasFullAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerCanvasFullAccess",
  ),
  amazonSageMakerClusterInstanceRolePolicy(
    "arn:aws:iam::aws:policy/AmazonSageMakerClusterInstanceRolePolicy",
  ),
  amazonSageMakerCoreServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonSageMakerCoreServiceRolePolicy",
  ),
  amazonSageMakerEdgeDeviceFleetPolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerEdgeDeviceFleetPolicy",
  ),
  amazonSageMakerFeatureStoreAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerFeatureStoreAccess",
  ),
  amazonSageMakerFullAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerFullAccess",
  ),
  amazonSageMakerGeospatialExecutionRole(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerGeospatialExecutionRole",
  ),
  amazonSageMakerGeospatialFullAccess(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerGeospatialFullAccess",
  ),
  amazonSageMakerGroundTruthExecution(
    "arn:aws:iam::aws:policy/AmazonSageMakerGroundTruthExecution",
  ),
  amazonSageMakerMechanicalTurkAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerMechanicalTurkAccess",
  ),
  amazonSageMakerModelGovernanceUseAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerModelGovernanceUseAccess",
  ),
  amazonSageMakerModelRegistryFullAccess(
    "arn:aws:iam::aws:policy/AmazonSageMakerModelRegistryFullAccess",
  ),
  amazonSageMakerNotebooksServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonSageMakerNotebooksServiceRolePolicy",
  ),
  amazonSageMakerPartnerServiceCatalogProductsApiGatewayServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerPartnerServiceCatalogProductsApiGatewayServiceRolePolicy",
  ),
  amazonSageMakerPartnerServiceCatalogProductsCloudFormationServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerPartnerServiceCatalogProductsCloudFormationServiceRolePolicy",
  ),
  amazonSageMakerPartnerServiceCatalogProductsLambdaServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerPartnerServiceCatalogProductsLambdaServiceRolePolicy",
  ),
  amazonSageMakerPipelinesIntegrations(
    "arn:aws:iam::aws:policy/AmazonSageMakerPipelinesIntegrations",
  ),
  amazonSageMakerReadOnly("arn:aws:iam::aws:policy/AmazonSageMakerReadOnly"),
  amazonSageMakerServiceCatalogProductsApiGatewayServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsApiGatewayServiceRolePolicy",
  ),
  amazonSageMakerServiceCatalogProductsCloudformationServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsCloudformationServiceRolePolicy",
  ),
  amazonSageMakerServiceCatalogProductsCodeBuildServiceRolePolicy(
    "arn:aws:iam::aws:policy/AmazonSageMakerServiceCatalogProductsCodeBuildServiceRolePolicy",
  ),
  amazonSageMakerServiceCatalogProductsCodePipelineServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsCodePipelineServiceRolePolicy",
  ),
  amazonSageMakerServiceCatalogProductsEventsServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsEventsServiceRolePolicy",
  ),
  amazonSageMakerServiceCatalogProductsFirehoseServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsFirehoseServiceRolePolicy",
  ),
  amazonSageMakerServiceCatalogProductsGlueServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsGlueServiceRolePolicy",
  ),
  amazonSageMakerServiceCatalogProductsLambdaServiceRolePolicy(
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsLambdaServiceRolePolicy",
  ),
  amazonSecurityLakeAdministrator(
    "arn:aws:iam::aws:policy/AmazonSecurityLakeAdministrator",
  ),
  amazonSecurityLakeMetastoreManager(
    "arn:aws:iam::aws:policy/service-role/AmazonSecurityLakeMetastoreManager",
  ),
  amazonSecurityLakePermissionsBoundary(
    "arn:aws:iam::aws:policy/AmazonSecurityLakePermissionsBoundary",
  ),
  amazonTextractFullAccess("arn:aws:iam::aws:policy/AmazonTextractFullAccess"),
  amazonTextractServiceRole(
    "arn:aws:iam::aws:policy/service-role/AmazonTextractServiceRole",
  ),
  amazonTimestreamConsoleFullAccess(
    "arn:aws:iam::aws:policy/AmazonTimestreamConsoleFullAccess",
  ),
  amazonTimestreamFullAccess(
    "arn:aws:iam::aws:policy/AmazonTimestreamFullAccess",
  ),
  amazonTimestreamInfluxDBFullAccess(
    "arn:aws:iam::aws:policy/AmazonTimestreamInfluxDBFullAccess",
  ),
  amazonTimestreamInfluxDBServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonTimestreamInfluxDBServiceRolePolicy",
  ),
  amazonTimestreamReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonTimestreamReadOnlyAccess",
  ),
  amazonTranscribeFullAccess(
    "arn:aws:iam::aws:policy/AmazonTranscribeFullAccess",
  ),
  amazonTranscribeReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonTranscribeReadOnlyAccess",
  ),
  amazonVPCCrossAccountNetworkInterfaceOperations(
    "arn:aws:iam::aws:policy/AmazonVPCCrossAccountNetworkInterfaceOperations",
  ),
  amazonVPCFullAccess("arn:aws:iam::aws:policy/AmazonVPCFullAccess"),
  amazonVPCNetworkAccessAnalyzerFullAccessPolicy(
    "arn:aws:iam::aws:policy/AmazonVPCNetworkAccessAnalyzerFullAccessPolicy",
  ),
  amazonVPCReachabilityAnalyzerFullAccessPolicy(
    "arn:aws:iam::aws:policy/AmazonVPCReachabilityAnalyzerFullAccessPolicy",
  ),
  amazonVPCReachabilityAnalyzerPathComponentReadPolicy(
    "arn:aws:iam::aws:policy/AmazonVPCReachabilityAnalyzerPathComponentReadPolicy",
  ),
  amazonVPCReadOnlyAccess("arn:aws:iam::aws:policy/AmazonVPCReadOnlyAccess"),
  amazonWorkDocsFullAccess("arn:aws:iam::aws:policy/AmazonWorkDocsFullAccess"),
  amazonWorkDocsReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonWorkDocsReadOnlyAccess",
  ),
  amazonWorkMailEventsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonWorkMailEventsServiceRolePolicy",
  ),
  amazonWorkMailFullAccess("arn:aws:iam::aws:policy/AmazonWorkMailFullAccess"),
  amazonWorkMailMessageFlowFullAccess(
    "arn:aws:iam::aws:policy/AmazonWorkMailMessageFlowFullAccess",
  ),
  amazonWorkMailMessageFlowReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonWorkMailMessageFlowReadOnlyAccess",
  ),
  amazonWorkMailReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonWorkMailReadOnlyAccess",
  ),
  amazonWorkSpacesAdmin("arn:aws:iam::aws:policy/AmazonWorkSpacesAdmin"),
  amazonWorkSpacesApplicationManagerAdminAccess(
    "arn:aws:iam::aws:policy/AmazonWorkSpacesApplicationManagerAdminAccess",
  ),
  amazonWorkSpacesSelfServiceAccess(
    "arn:aws:iam::aws:policy/AmazonWorkSpacesSelfServiceAccess",
  ),
  amazonWorkSpacesServiceAccess(
    "arn:aws:iam::aws:policy/AmazonWorkSpacesServiceAccess",
  ),
  amazonWorkSpacesWebReadOnly(
    "arn:aws:iam::aws:policy/AmazonWorkSpacesWebReadOnly",
  ),
  amazonWorkSpacesWebServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AmazonWorkSpacesWebServiceRolePolicy",
  ),
  amazonWorkspacesPCAAccess(
    "arn:aws:iam::aws:policy/AmazonWorkspacesPCAAccess",
  ),
  amazonZocaloFullAccess("arn:aws:iam::aws:policy/AmazonZocaloFullAccess"),
  amazonZocaloReadOnlyAccess(
    "arn:aws:iam::aws:policy/AmazonZocaloReadOnlyAccess",
  ),
  amplifyBackendDeployFullAccess(
    "arn:aws:iam::aws:policy/service-role/AmplifyBackendDeployFullAccess",
  ),
  appIntegrationsServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AppIntegrationsServiceLinkedRolePolicy",
  ),
  appRunnerNetworkingServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AppRunnerNetworkingServiceRolePolicy",
  ),
  appRunnerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AppRunnerServiceRolePolicy",
  ),
  applicationAutoScalingForAmazonAppStreamAccess(
    "arn:aws:iam::aws:policy/service-role/ApplicationAutoScalingForAmazonAppStreamAccess",
  ),
  applicationDiscoveryServiceContinuousExportServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ApplicationDiscoveryServiceContinuousExportServiceRolePolicy",
  ),
  autoScalingConsoleFullAccess(
    "arn:aws:iam::aws:policy/AutoScalingConsoleFullAccess",
  ),
  autoScalingConsoleReadOnlyAccess(
    "arn:aws:iam::aws:policy/AutoScalingConsoleReadOnlyAccess",
  ),
  autoScalingFullAccess("arn:aws:iam::aws:policy/AutoScalingFullAccess"),
  autoScalingNotificationAccessRole(
    "arn:aws:iam::aws:policy/service-role/AutoScalingNotificationAccessRole",
  ),
  autoScalingReadOnlyAccess(
    "arn:aws:iam::aws:policy/AutoScalingReadOnlyAccess",
  ),
  autoScalingServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/AutoScalingServiceRolePolicy",
  ),
  awsGlueDataBrewFullAccessPolicy(
    "arn:aws:iam::aws:policy/AwsGlueDataBrewFullAccessPolicy",
  ),
  awsGlueSessionUserRestrictedNotebookPolicy(
    "arn:aws:iam::aws:policy/AwsGlueSessionUserRestrictedNotebookPolicy",
  ),
  awsGlueSessionUserRestrictedNotebookServiceRole(
    "arn:aws:iam::aws:policy/service-role/AwsGlueSessionUserRestrictedNotebookServiceRole",
  ),
  awsGlueSessionUserRestrictedPolicy(
    "arn:aws:iam::aws:policy/AwsGlueSessionUserRestrictedPolicy",
  ),
  awsGlueSessionUserRestrictedServiceRole(
    "arn:aws:iam::aws:policy/service-role/AwsGlueSessionUserRestrictedServiceRole",
  ),
  batchServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/BatchServiceRolePolicy",
  ),
  billing("arn:aws:iam::aws:policy/job-function/Billing"),
  certificateManagerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CertificateManagerServiceRolePolicy",
  ),
  clientVPNServiceConnectionsRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ClientVPNServiceConnectionsRolePolicy",
  ),
  clientVPNServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ClientVPNServiceRolePolicy",
  ),
  cloudFormationStackSetsOrgAdminServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudFormationStackSetsOrgAdminServiceRolePolicy",
  ),
  cloudFormationStackSetsOrgMemberServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudFormationStackSetsOrgMemberServiceRolePolicy",
  ),
  cloudFrontFullAccess("arn:aws:iam::aws:policy/CloudFrontFullAccess"),
  cloudFrontReadOnlyAccess("arn:aws:iam::aws:policy/CloudFrontReadOnlyAccess"),
  cloudHSMServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudHSMServiceRolePolicy",
  ),
  cloudSearchFullAccess("arn:aws:iam::aws:policy/CloudSearchFullAccess"),
  cloudSearchReadOnlyAccess(
    "arn:aws:iam::aws:policy/CloudSearchReadOnlyAccess",
  ),
  cloudTrailServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudTrailServiceRolePolicy",
  ),
  cloudWatchCrossAccountAccess(
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatch-CrossAccountAccess",
  ),
  cloudWatchActionsEC2Access(
    "arn:aws:iam::aws:policy/CloudWatchActionsEC2Access",
  ),
  cloudWatchAgentAdminPolicy(
    "arn:aws:iam::aws:policy/CloudWatchAgentAdminPolicy",
  ),
  cloudWatchAgentServerPolicy(
    "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy",
  ),
  cloudWatchApplicationInsightsFullAccess(
    "arn:aws:iam::aws:policy/CloudWatchApplicationInsightsFullAccess",
  ),
  cloudWatchApplicationInsightsReadOnlyAccess(
    "arn:aws:iam::aws:policy/CloudWatchApplicationInsightsReadOnlyAccess",
  ),
  cloudWatchApplicationSignalsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatchApplicationSignalsServiceRolePolicy",
  ),
  cloudWatchAutomaticDashboardsAccess(
    "arn:aws:iam::aws:policy/CloudWatchAutomaticDashboardsAccess",
  ),
  cloudWatchCrossAccountSharingConfiguration(
    "arn:aws:iam::aws:policy/CloudWatchCrossAccountSharingConfiguration",
  ),
  cloudWatchEventsBuiltInTargetExecutionAccess(
    "arn:aws:iam::aws:policy/service-role/CloudWatchEventsBuiltInTargetExecutionAccess",
  ),
  cloudWatchEventsFullAccess(
    "arn:aws:iam::aws:policy/CloudWatchEventsFullAccess",
  ),
  cloudWatchEventsInvocationAccess(
    "arn:aws:iam::aws:policy/service-role/CloudWatchEventsInvocationAccess",
  ),
  cloudWatchEventsReadOnlyAccess(
    "arn:aws:iam::aws:policy/CloudWatchEventsReadOnlyAccess",
  ),
  cloudWatchEventsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatchEventsServiceRolePolicy",
  ),
  cloudWatchFullAccess("arn:aws:iam::aws:policy/CloudWatchFullAccess"),
  cloudWatchFullAccessV2("arn:aws:iam::aws:policy/CloudWatchFullAccessV2"),
  cloudWatchInternetMonitorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatchInternetMonitorServiceRolePolicy",
  ),
  cloudWatchLambdaInsightsExecutionRolePolicy(
    "arn:aws:iam::aws:policy/CloudWatchLambdaInsightsExecutionRolePolicy",
  ),
  cloudWatchLogsCrossAccountSharingConfiguration(
    "arn:aws:iam::aws:policy/CloudWatchLogsCrossAccountSharingConfiguration",
  ),
  cloudWatchLogsFullAccess("arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"),
  cloudWatchLogsReadOnlyAccess(
    "arn:aws:iam::aws:policy/CloudWatchLogsReadOnlyAccess",
  ),
  cloudWatchNetworkMonitorServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatchNetworkMonitorServiceRolePolicy",
  ),
  cloudWatchReadOnlyAccess("arn:aws:iam::aws:policy/CloudWatchReadOnlyAccess"),
  cloudWatchSyntheticsFullAccess(
    "arn:aws:iam::aws:policy/CloudWatchSyntheticsFullAccess",
  ),
  cloudWatchSyntheticsReadOnlyAccess(
    "arn:aws:iam::aws:policy/CloudWatchSyntheticsReadOnlyAccess",
  ),
  cloudwatchApplicationInsightsServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CloudwatchApplicationInsightsServiceLinkedRolePolicy",
  ),
  comprehendDataAccessRolePolicy(
    "arn:aws:iam::aws:policy/service-role/ComprehendDataAccessRolePolicy",
  ),
  comprehendFullAccess("arn:aws:iam::aws:policy/ComprehendFullAccess"),
  comprehendMedicalFullAccess(
    "arn:aws:iam::aws:policy/ComprehendMedicalFullAccess",
  ),
  comprehendReadOnly("arn:aws:iam::aws:policy/ComprehendReadOnly"),
  computeOptimizerReadOnlyAccess(
    "arn:aws:iam::aws:policy/ComputeOptimizerReadOnlyAccess",
  ),
  computeOptimizerServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ComputeOptimizerServiceRolePolicy",
  ),
  configConformsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ConfigConformsServiceRolePolicy",
  ),
  costOptimizationHubAdminAccess(
    "arn:aws:iam::aws:policy/CostOptimizationHubAdminAccess",
  ),
  costOptimizationHubReadOnlyAccess(
    "arn:aws:iam::aws:policy/CostOptimizationHubReadOnlyAccess",
  ),
  costOptimizationHubServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CostOptimizationHubServiceRolePolicy",
  ),
  customerProfilesServiceLinkedRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/CustomerProfilesServiceLinkedRolePolicy",
  ),
  dAXServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/DAXServiceRolePolicy",
  ),
  dataScientist("arn:aws:iam::aws:policy/job-function/DataScientist"),
  databaseAdministrator(
    "arn:aws:iam::aws:policy/job-function/DatabaseAdministrator",
  ),
  dynamoDBCloudWatchContributorInsightsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/DynamoDBCloudWatchContributorInsightsServiceRolePolicy",
  ),
  dynamoDBKinesisReplicationServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/DynamoDBKinesisReplicationServiceRolePolicy",
  ),
  dynamoDBReplicationServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/DynamoDBReplicationServiceRolePolicy",
  ),
  eC2FastLaunchServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/EC2FastLaunchServiceRolePolicy",
  ),
  eC2FleetTimeShiftableServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/EC2FleetTimeShiftableServiceRolePolicy",
  ),
  eC2ImageBuilderLifecycleExecutionPolicy(
    "arn:aws:iam::aws:policy/service-role/EC2ImageBuilderLifecycleExecutionPolicy",
  ),
  eC2InstanceConnect("arn:aws:iam::aws:policy/EC2InstanceConnect"),
  eC2InstanceProfileForImageBuilder(
    "arn:aws:iam::aws:policy/EC2InstanceProfileForImageBuilder",
  ),
  eC2InstanceProfileForImageBuilderECRContainerBuilds(
    "arn:aws:iam::aws:policy/EC2InstanceProfileForImageBuilderECRContainerBuilds",
  ),
  eCRReplicationServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ECRReplicationServiceRolePolicy",
  ),
  eMRDescribeClusterPolicyForEMRWAL(
    "arn:aws:iam::aws:policy/aws-service-role/EMRDescribeClusterPolicyForEMRWAL",
  ),
  ec2ImageBuilderCrossAccountDistributionAccess(
    "arn:aws:iam::aws:policy/Ec2ImageBuilderCrossAccountDistributionAccess",
  ),
  ec2InstanceConnectEndpoint(
    "arn:aws:iam::aws:policy/aws-service-role/Ec2InstanceConnectEndpoint",
  ),
  elastiCacheServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ElastiCacheServiceRolePolicy",
  ),
  elasticLoadBalancingFullAccess(
    "arn:aws:iam::aws:policy/ElasticLoadBalancingFullAccess",
  ),
  elasticLoadBalancingReadOnly(
    "arn:aws:iam::aws:policy/ElasticLoadBalancingReadOnly",
  ),
  elementalActivationsDownloadSoftwareAccess(
    "arn:aws:iam::aws:policy/ElementalActivationsDownloadSoftwareAccess",
  ),
  elementalActivationsFullAccess(
    "arn:aws:iam::aws:policy/ElementalActivationsFullAccess",
  ),
  elementalActivationsGenerateLicenses(
    "arn:aws:iam::aws:policy/ElementalActivationsGenerateLicenses",
  ),
  elementalActivationsReadOnlyAccess(
    "arn:aws:iam::aws:policy/ElementalActivationsReadOnlyAccess",
  ),
  elementalAppliancesSoftwareFullAccess(
    "arn:aws:iam::aws:policy/ElementalAppliancesSoftwareFullAccess",
  ),
  elementalAppliancesSoftwareReadOnlyAccess(
    "arn:aws:iam::aws:policy/ElementalAppliancesSoftwareReadOnlyAccess",
  ),
  elementalSupportCenterFullAccess(
    "arn:aws:iam::aws:policy/ElementalSupportCenterFullAccess",
  ),
  fMSServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/FMSServiceRolePolicy",
  ),
  fSxDeleteServiceLinkedRoleAccess(
    "arn:aws:iam::aws:policy/aws-service-role/FSxDeleteServiceLinkedRoleAccess",
  ),
  globalAcceleratorFullAccess(
    "arn:aws:iam::aws:policy/GlobalAcceleratorFullAccess",
  ),
  globalAcceleratorReadOnlyAccess(
    "arn:aws:iam::aws:policy/GlobalAcceleratorReadOnlyAccess",
  ),
  greengrassOTAUpdateArtifactAccess(
    "arn:aws:iam::aws:policy/service-role/GreengrassOTAUpdateArtifactAccess",
  ),
  groundTruthSyntheticConsoleFullAccess(
    "arn:aws:iam::aws:policy/GroundTruthSyntheticConsoleFullAccess",
  ),
  groundTruthSyntheticConsoleReadOnlyAccess(
    "arn:aws:iam::aws:policy/GroundTruthSyntheticConsoleReadOnlyAccess",
  ),
  healthOrganizationsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/Health_OrganizationsServiceRolePolicy",
  ),
  iAMAccessAdvisorReadOnly("arn:aws:iam::aws:policy/IAMAccessAdvisorReadOnly"),
  iAMAccessAnalyzerFullAccess(
    "arn:aws:iam::aws:policy/IAMAccessAnalyzerFullAccess",
  ),
  iAMAccessAnalyzerReadOnlyAccess(
    "arn:aws:iam::aws:policy/IAMAccessAnalyzerReadOnlyAccess",
  ),
  iAMFullAccess("arn:aws:iam::aws:policy/IAMFullAccess"),
  iAMReadOnlyAccess("arn:aws:iam::aws:policy/IAMReadOnlyAccess"),
  iAMSelfManageServiceSpecificCredentials(
    "arn:aws:iam::aws:policy/IAMSelfManageServiceSpecificCredentials",
  ),
  iAMUserChangePassword("arn:aws:iam::aws:policy/IAMUserChangePassword"),
  iAMUserSSHKeys("arn:aws:iam::aws:policy/IAMUserSSHKeys"),
  iVSFullAccess("arn:aws:iam::aws:policy/IVSFullAccess"),
  iVSReadOnlyAccess("arn:aws:iam::aws:policy/IVSReadOnlyAccess"),
  iVSRecordToS3("arn:aws:iam::aws:policy/aws-service-role/IVSRecordToS3"),
  kafkaConnectServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/KafkaConnectServiceRolePolicy",
  ),
  kafkaServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/KafkaServiceRolePolicy",
  ),
  keyspacesReplicationServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/KeyspacesReplicationServiceRolePolicy",
  ),
  lakeFormationDataAccessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/LakeFormationDataAccessServiceRolePolicy",
  ),
  lexBotPolicy("arn:aws:iam::aws:policy/aws-service-role/LexBotPolicy"),
  lexChannelPolicy("arn:aws:iam::aws:policy/aws-service-role/LexChannelPolicy"),
  lightsailExportAccess(
    "arn:aws:iam::aws:policy/aws-service-role/LightsailExportAccess",
  ),
  mediaConnectGatewayInstanceRolePolicy(
    "arn:aws:iam::aws:policy/MediaConnectGatewayInstanceRolePolicy",
  ),
  mediaPackageServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/MediaPackageServiceRolePolicy",
  ),
  memoryDBServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/MemoryDBServiceRolePolicy",
  ),
  migrationHubDMSAccessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/MigrationHubDMSAccessServiceRolePolicy",
  ),
  migrationHubSMSAccessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/MigrationHubSMSAccessServiceRolePolicy",
  ),
  migrationHubServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/MigrationHubServiceRolePolicy",
  ),
  monitronServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/MonitronServiceRolePolicy",
  ),
  neptuneConsoleFullAccess("arn:aws:iam::aws:policy/NeptuneConsoleFullAccess"),
  neptuneFullAccess("arn:aws:iam::aws:policy/NeptuneFullAccess"),
  neptuneGraphReadOnlyAccess(
    "arn:aws:iam::aws:policy/NeptuneGraphReadOnlyAccess",
  ),
  neptuneReadOnlyAccess("arn:aws:iam::aws:policy/NeptuneReadOnlyAccess"),
  networkAdministrator(
    "arn:aws:iam::aws:policy/job-function/NetworkAdministrator",
  ),
  oAMFullAccess("arn:aws:iam::aws:policy/OAMFullAccess"),
  oAMReadOnlyAccess("arn:aws:iam::aws:policy/OAMReadOnlyAccess"),
  partnerCentralAccountManagementUserRoleAssociation(
    "arn:aws:iam::aws:policy/PartnerCentralAccountManagementUserRoleAssociation",
  ),
  powerUserAccess("arn:aws:iam::aws:policy/PowerUserAccess"),
  quickSightAccessForS3StorageManagementAnalyticsReadOnly(
    "arn:aws:iam::aws:policy/service-role/QuickSightAccessForS3StorageManagementAnalyticsReadOnly",
  ),
  rDSCloudHsmAuthorizationRole(
    "arn:aws:iam::aws:policy/service-role/RDSCloudHsmAuthorizationRole",
  ),
  rOSAAmazonEBSCSIDriverOperatorPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSAAmazonEBSCSIDriverOperatorPolicy",
  ),
  rOSACloudNetworkConfigOperatorPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSACloudNetworkConfigOperatorPolicy",
  ),
  rOSAControlPlaneOperatorPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSAControlPlaneOperatorPolicy",
  ),
  rOSAImageRegistryOperatorPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSAImageRegistryOperatorPolicy",
  ),
  rOSAIngressOperatorPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSAIngressOperatorPolicy",
  ),
  rOSAInstallerPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSAInstallerPolicy",
  ),
  rOSAKMSProviderPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSAKMSProviderPolicy",
  ),
  rOSAKubeControllerPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSAKubeControllerPolicy",
  ),
  rOSAManageSubscription("arn:aws:iam::aws:policy/ROSAManageSubscription"),
  rOSANodePoolManagementPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSANodePoolManagementPolicy",
  ),
  rOSASRESupportPolicy(
    "arn:aws:iam::aws:policy/service-role/ROSASRESupportPolicy",
  ),
  rOSAWorkerInstancePolicy(
    "arn:aws:iam::aws:policy/service-role/ROSAWorkerInstancePolicy",
  ),
  readOnlyAccess("arn:aws:iam::aws:policy/ReadOnlyAccess"),
  resourceGroupsServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ResourceGroupsServiceRolePolicy",
  ),
  resourceGroupsandTagEditorFullAccess(
    "arn:aws:iam::aws:policy/ResourceGroupsandTagEditorFullAccess",
  ),
  resourceGroupsandTagEditorReadOnlyAccess(
    "arn:aws:iam::aws:policy/ResourceGroupsandTagEditorReadOnlyAccess",
  ),
  route53RecoveryReadinessServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/Route53RecoveryReadinessServiceRolePolicy",
  ),
  route53ResolverServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/Route53ResolverServiceRolePolicy",
  ),
  s3StorageLensServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/S3StorageLensServiceRolePolicy",
  ),
  secretsManagerReadWrite("arn:aws:iam::aws:policy/SecretsManagerReadWrite"),
  securityAudit("arn:aws:iam::aws:policy/SecurityAudit"),
  securityLakeServiceLinkedRole(
    "arn:aws:iam::aws:policy/aws-service-role/SecurityLakeServiceLinkedRole",
  ),
  serverMigrationConnector("arn:aws:iam::aws:policy/ServerMigrationConnector"),
  serverMigrationServiceConsoleFullAccess(
    "arn:aws:iam::aws:policy/ServerMigrationServiceConsoleFullAccess",
  ),
  serverMigrationServiceLaunchRole(
    "arn:aws:iam::aws:policy/service-role/ServerMigrationServiceLaunchRole",
  ),
  serverMigrationServiceRoleForInstanceValidation(
    "arn:aws:iam::aws:policy/service-role/ServerMigrationServiceRoleForInstanceValidation",
  ),
  aWSServerMigrationServiceRole(
    "arn:aws:iam::aws:policy/service-role/ServerMigration_ServiceRole",
  ),
  serviceQuotasFullAccess("arn:aws:iam::aws:policy/ServiceQuotasFullAccess"),
  serviceQuotasReadOnlyAccess(
    "arn:aws:iam::aws:policy/ServiceQuotasReadOnlyAccess",
  ),
  serviceQuotasServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/ServiceQuotasServiceRolePolicy",
  ),
  simpleWorkflowFullAccess("arn:aws:iam::aws:policy/SimpleWorkflowFullAccess"),
  supportUser("arn:aws:iam::aws:policy/job-function/SupportUser"),
  systemAdministrator(
    "arn:aws:iam::aws:policy/job-function/SystemAdministrator",
  ),
  translateFullAccess("arn:aws:iam::aws:policy/TranslateFullAccess"),
  translateReadOnly("arn:aws:iam::aws:policy/TranslateReadOnly"),
  vMImportExportRoleForAWSConnector(
    "arn:aws:iam::aws:policy/service-role/VMImportExportRoleForAWSConnector",
  ),
  vPCLatticeFullAccess("arn:aws:iam::aws:policy/VPCLatticeFullAccess"),
  vPCLatticeReadOnlyAccess("arn:aws:iam::aws:policy/VPCLatticeReadOnlyAccess"),
  vPCLatticeServicesInvokeAccess(
    "arn:aws:iam::aws:policy/VPCLatticeServicesInvokeAccess",
  ),
  viewOnlyAccess("arn:aws:iam::aws:policy/job-function/ViewOnlyAccess"),
  wAFLoggingServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/WAFLoggingServiceRolePolicy",
  ),
  wAFRegionalLoggingServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/WAFRegionalLoggingServiceRolePolicy",
  ),
  wAFV2LoggingServiceRolePolicy(
    "arn:aws:iam::aws:policy/aws-service-role/WAFV2LoggingServiceRolePolicy",
  ),
  wellArchitectedConsoleFullAccess(
    "arn:aws:iam::aws:policy/WellArchitectedConsoleFullAccess",
  ),
  wellArchitectedConsoleReadOnlyAccess(
    "arn:aws:iam::aws:policy/WellArchitectedConsoleReadOnlyAccess",
  );

  static ManagedPolicy fromValue(String value) => switch (value) {
    "arn:aws:iam::aws:policy/aws-service-role/APIGatewayServiceRolePolicy" =>
      .aPIGatewayServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSAccountActivityAccess" =>
      .aWSAccountActivityAccess,
    "arn:aws:iam::aws:policy/AWSAccountManagementFullAccess" =>
      .aWSAccountManagementFullAccess,
    "arn:aws:iam::aws:policy/AWSAccountManagementReadOnlyAccess" =>
      .aWSAccountManagementReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSAccountUsageReportAccess" =>
      .aWSAccountUsageReportAccess,
    "arn:aws:iam::aws:policy/AWSAgentlessDiscoveryService" =>
      .aWSAgentlessDiscoveryService,
    "arn:aws:iam::aws:policy/AWSAppFabricFullAccess" => .aWSAppFabricFullAccess,
    "arn:aws:iam::aws:policy/AWSAppFabricReadOnlyAccess" =>
      .aWSAppFabricReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSAppFabricServiceRolePolicy" =>
      .aWSAppFabricServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSAppMeshEnvoyAccess" => .aWSAppMeshEnvoyAccess,
    "arn:aws:iam::aws:policy/AWSAppMeshFullAccess" => .aWSAppMeshFullAccess,
    "arn:aws:iam::aws:policy/AWSAppMeshPreviewEnvoyAccess" =>
      .aWSAppMeshPreviewEnvoyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSAppMeshPreviewServiceRolePolicy" =>
      .aWSAppMeshPreviewServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSAppMeshReadOnly" => .aWSAppMeshReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AWSAppMeshServiceRolePolicy" =>
      .aWSAppMeshServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSAppRunnerFullAccess" => .aWSAppRunnerFullAccess,
    "arn:aws:iam::aws:policy/AWSAppRunnerReadOnlyAccess" =>
      .aWSAppRunnerReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSAppRunnerServicePolicyForECRAccess" =>
      .aWSAppRunnerServicePolicyForECRAccess,
    "arn:aws:iam::aws:policy/AWSAppSyncAdministrator" =>
      .aWSAppSyncAdministrator,
    "arn:aws:iam::aws:policy/AWSAppSyncInvokeFullAccess" =>
      .aWSAppSyncInvokeFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSAppSyncPushToCloudWatchLogs" =>
      .aWSAppSyncPushToCloudWatchLogs,
    "arn:aws:iam::aws:policy/AWSAppSyncSchemaAuthor" => .aWSAppSyncSchemaAuthor,
    "arn:aws:iam::aws:policy/aws-service-role/AWSAppSyncServiceRolePolicy" =>
      .aWSAppSyncServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoScalingCustomResourcePolicy" =>
      .aWSApplicationAutoScalingCustomResourcePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingAppStreamFleetPolicy" =>
      .aWSApplicationAutoscalingAppStreamFleetPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingCassandraTablePolicy" =>
      .aWSApplicationAutoscalingCassandraTablePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingComprehendEndpointPolicy" =>
      .aWSApplicationAutoscalingComprehendEndpointPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingDynamoDBTablePolicy" =>
      .aWSApplicationAutoscalingDynamoDBTablePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingEC2SpotFleetRequestPolicy" =>
      .aWSApplicationAutoscalingEC2SpotFleetRequestPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingECSServicePolicy" =>
      .aWSApplicationAutoscalingECSServicePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingEMRInstanceGroupPolicy" =>
      .aWSApplicationAutoscalingEMRInstanceGroupPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingElastiCacheRGPolicy" =>
      .aWSApplicationAutoscalingElastiCacheRGPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingKafkaClusterPolicy" =>
      .aWSApplicationAutoscalingKafkaClusterPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingLambdaConcurrencyPolicy" =>
      .aWSApplicationAutoscalingLambdaConcurrencyPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingNeptuneClusterPolicy" =>
      .aWSApplicationAutoscalingNeptuneClusterPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingRDSClusterPolicy" =>
      .aWSApplicationAutoscalingRDSClusterPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingSageMakerEndpointPolicy" =>
      .aWSApplicationAutoscalingSageMakerEndpointPolicy,
    "arn:aws:iam::aws:policy/AWSApplicationDiscoveryAgentAccess" =>
      .aWSApplicationDiscoveryAgentAccess,
    "arn:aws:iam::aws:policy/AWSApplicationDiscoveryAgentlessCollectorAccess" =>
      .aWSApplicationDiscoveryAgentlessCollectorAccess,
    "arn:aws:iam::aws:policy/AWSApplicationDiscoveryServiceFullAccess" =>
      .aWSApplicationDiscoveryServiceFullAccess,
    "arn:aws:iam::aws:policy/AWSApplicationMigrationAgentInstallationPolicy" =>
      .aWSApplicationMigrationAgentInstallationPolicy,
    "arn:aws:iam::aws:policy/AWSApplicationMigrationAgentPolicy" =>
      .aWSApplicationMigrationAgentPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSApplicationMigrationAgentPolicy_v2" =>
      .aWSApplicationMigrationAgentPolicyV2,
    "arn:aws:iam::aws:policy/service-role/AWSApplicationMigrationConversionServerPolicy" =>
      .aWSApplicationMigrationConversionServerPolicy,
    "arn:aws:iam::aws:policy/AWSApplicationMigrationEC2Access" =>
      .aWSApplicationMigrationEC2Access,
    "arn:aws:iam::aws:policy/AWSApplicationMigrationFullAccess" =>
      .aWSApplicationMigrationFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSApplicationMigrationMGHAccess" =>
      .aWSApplicationMigrationMGHAccess,
    "arn:aws:iam::aws:policy/AWSApplicationMigrationReadOnlyAccess" =>
      .aWSApplicationMigrationReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSApplicationMigrationReplicationServerPolicy" =>
      .aWSApplicationMigrationReplicationServerPolicy,
    "arn:aws:iam::aws:policy/AWSApplicationMigrationSSMAccess" =>
      .aWSApplicationMigrationSSMAccess,
    "arn:aws:iam::aws:policy/AWSApplicationMigrationServiceEc2InstancePolicy" =>
      .aWSApplicationMigrationServiceEc2InstancePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSApplicationMigrationServiceRolePolicy" =>
      .aWSApplicationMigrationServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSApplicationMigrationVCenterClientPolicy" =>
      .aWSApplicationMigrationVCenterClientPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSArtifactAccountSync" =>
      .aWSArtifactAccountSync,
    "arn:aws:iam::aws:policy/AWSArtifactReportsReadOnlyAccess" =>
      .aWSArtifactReportsReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSArtifactServiceRolePolicy" =>
      .aWSArtifactServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSAuditManagerAdministratorAccess" =>
      .aWSAuditManagerAdministratorAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSAuditManagerServiceRolePolicy" =>
      .aWSAuditManagerServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSAutoScalingPlansEC2AutoScalingPolicy" =>
      .aWSAutoScalingPlansEC2AutoScalingPolicy,
    "arn:aws:iam::aws:policy/AWSBackupAuditAccess" => .aWSBackupAuditAccess,
    "arn:aws:iam::aws:policy/AWSBackupDataTransferAccess" =>
      .aWSBackupDataTransferAccess,
    "arn:aws:iam::aws:policy/AWSBackupFullAccess" => .aWSBackupFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSBackupGatewayServiceRolePolicyForVirtualMachineMetadataSync" =>
      .aWSBackupGatewayServiceRolePolicyForVirtualMachineMetadataSync,
    "arn:aws:iam::aws:policy/AWSBackupOperatorAccess" =>
      .aWSBackupOperatorAccess,
    "arn:aws:iam::aws:policy/AWSBackupOrganizationAdminAccess" =>
      .aWSBackupOrganizationAdminAccess,
    "arn:aws:iam::aws:policy/AWSBackupRestoreAccessForSAPHANA" =>
      .aWSBackupRestoreAccessForSAPHANA,
    "arn:aws:iam::aws:policy/aws-service-role/AWSBackupServiceLinkedRolePolicyForBackup" =>
      .aWSBackupServiceLinkedRolePolicyForBackup,
    "arn:aws:iam::aws:policy/aws-service-role/AWSBackupServiceLinkedRolePolicyForBackupTest" =>
      .aWSBackupServiceLinkedRolePolicyForBackupTest,
    "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup" =>
      .aWSBackupServiceRolePolicyForBackup,
    "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForRestores" =>
      .aWSBackupServiceRolePolicyForRestores,
    "arn:aws:iam::aws:policy/AWSBackupServiceRolePolicyForS3Backup" =>
      .aWSBackupServiceRolePolicyForS3Backup,
    "arn:aws:iam::aws:policy/AWSBackupServiceRolePolicyForS3Restore" =>
      .aWSBackupServiceRolePolicyForS3Restore,
    "arn:aws:iam::aws:policy/AWSBatchFullAccess" => .aWSBatchFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSBatchServiceEventTargetRole" =>
      .aWSBatchServiceEventTargetRole,
    "arn:aws:iam::aws:policy/service-role/AWSBatchServiceRole" =>
      .aWSBatchServiceRole,
    "arn:aws:iam::aws:policy/AWSBillingConductorFullAccess" =>
      .aWSBillingConductorFullAccess,
    "arn:aws:iam::aws:policy/AWSBillingConductorReadOnlyAccess" =>
      .aWSBillingConductorReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess" =>
      .aWSBillingReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSBudgetsActionsWithAWSResourceControlAccess" =>
      .aWSBudgetsActionsWithAWSResourceControlAccess,
    "arn:aws:iam::aws:policy/AWSBudgetsActions_RolePolicyForResourceAdministrationWithSSM" =>
      .aWSBudgetsActionsRolePolicyForResourceAdministrationWithSSM,
    "arn:aws:iam::aws:policy/AWSBudgetsReadOnlyAccess" =>
      .aWSBudgetsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSBugBustFullAccess" => .aWSBugBustFullAccess,
    "arn:aws:iam::aws:policy/AWSBugBustPlayerAccess" => .aWSBugBustPlayerAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSBugBustServiceRolePolicy" =>
      .aWSBugBustServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSCertificateManagerFullAccess" =>
      .aWSCertificateManagerFullAccess,
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAAuditor" =>
      .aWSCertificateManagerPrivateCAAuditor,
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAFullAccess" =>
      .aWSCertificateManagerPrivateCAFullAccess,
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAPrivilegedUser" =>
      .aWSCertificateManagerPrivateCAPrivilegedUser,
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAReadOnly" =>
      .aWSCertificateManagerPrivateCAReadOnly,
    "arn:aws:iam::aws:policy/AWSCertificateManagerPrivateCAUser" =>
      .aWSCertificateManagerPrivateCAUser,
    "arn:aws:iam::aws:policy/AWSCertificateManagerReadOnly" =>
      .aWSCertificateManagerReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AWSChatbotServiceLinkedRolePolicy" =>
      .aWSChatbotServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/AWSCleanRoomsFullAccess" =>
      .aWSCleanRoomsFullAccess,
    "arn:aws:iam::aws:policy/AWSCleanRoomsFullAccessNoQuerying" =>
      .aWSCleanRoomsFullAccessNoQuerying,
    "arn:aws:iam::aws:policy/AWSCleanRoomsMLFullAccess" =>
      .aWSCleanRoomsMLFullAccess,
    "arn:aws:iam::aws:policy/AWSCleanRoomsMLReadOnlyAccess" =>
      .aWSCleanRoomsMLReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSCleanRoomsReadOnlyAccess" =>
      .aWSCleanRoomsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSCloud9Administrator" => .aWSCloud9Administrator,
    "arn:aws:iam::aws:policy/AWSCloud9EnvironmentMember" =>
      .aWSCloud9EnvironmentMember,
    "arn:aws:iam::aws:policy/AWSCloud9SSMInstanceProfile" =>
      .aWSCloud9SSMInstanceProfile,
    "arn:aws:iam::aws:policy/aws-service-role/AWSCloud9ServiceRolePolicy" =>
      .aWSCloud9ServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSCloud9User" => .aWSCloud9User,
    "arn:aws:iam::aws:policy/AWSCloudFormationFullAccess" =>
      .aWSCloudFormationFullAccess,
    "arn:aws:iam::aws:policy/AWSCloudFormationReadOnlyAccess" =>
      .aWSCloudFormationReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSCloudFrontLogger" =>
      .aWSCloudFrontLogger,
    "arn:aws:iam::aws:policy/AWSCloudHSMFullAccess" => .aWSCloudHSMFullAccess,
    "arn:aws:iam::aws:policy/AWSCloudHSMReadOnlyAccess" =>
      .aWSCloudHSMReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSCloudHSMRole" => .aWSCloudHSMRole,
    "arn:aws:iam::aws:policy/AWSCloudMapDiscoverInstanceAccess" =>
      .aWSCloudMapDiscoverInstanceAccess,
    "arn:aws:iam::aws:policy/AWSCloudMapFullAccess" => .aWSCloudMapFullAccess,
    "arn:aws:iam::aws:policy/AWSCloudMapReadOnlyAccess" =>
      .aWSCloudMapReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSCloudMapRegisterInstanceAccess" =>
      .aWSCloudMapRegisterInstanceAccess,
    "arn:aws:iam::aws:policy/AWSCloudShellFullAccess" =>
      .aWSCloudShellFullAccess,
    "arn:aws:iam::aws:policy/AWSCloudTrail_FullAccess" => .cloudTrailFullAccess,
    "arn:aws:iam::aws:policy/AWSCloudTrail_ReadOnlyAccess" =>
      .cloudTrailReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSCloudWatchAlarms_ActionSSMIncidentsServiceRolePolicy" =>
      .aWSCloudWatchAlarmsActionSSMIncidentsServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess" =>
      .aWSCodeArtifactAdminAccess,
    "arn:aws:iam::aws:policy/AWSCodeArtifactReadOnlyAccess" =>
      .aWSCodeArtifactReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess" =>
      .aWSCodeBuildAdminAccess,
    "arn:aws:iam::aws:policy/AWSCodeBuildDeveloperAccess" =>
      .aWSCodeBuildDeveloperAccess,
    "arn:aws:iam::aws:policy/AWSCodeBuildReadOnlyAccess" =>
      .aWSCodeBuildReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess" =>
      .aWSCodeCommitFullAccess,
    "arn:aws:iam::aws:policy/AWSCodeCommitPowerUser" => .aWSCodeCommitPowerUser,
    "arn:aws:iam::aws:policy/AWSCodeCommitReadOnly" => .aWSCodeCommitReadOnly,
    "arn:aws:iam::aws:policy/AWSCodeDeployDeployerAccess" =>
      .aWSCodeDeployDeployerAccess,
    "arn:aws:iam::aws:policy/AWSCodeDeployFullAccess" =>
      .aWSCodeDeployFullAccess,
    "arn:aws:iam::aws:policy/AWSCodeDeployReadOnlyAccess" =>
      .aWSCodeDeployReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRole" =>
      .aWSCodeDeployRole,
    "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRoleForCloudFormation" =>
      .aWSCodeDeployRoleForCloudFormation,
    "arn:aws:iam::aws:policy/AWSCodeDeployRoleForECS" =>
      .aWSCodeDeployRoleForECS,
    "arn:aws:iam::aws:policy/AWSCodeDeployRoleForECSLimited" =>
      .aWSCodeDeployRoleForECSLimited,
    "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRoleForLambda" =>
      .aWSCodeDeployRoleForLambda,
    "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRoleForLambdaLimited" =>
      .aWSCodeDeployRoleForLambdaLimited,
    "arn:aws:iam::aws:policy/AWSCodePipelineApproverAccess" =>
      .aWSCodePipelineApproverAccess,
    "arn:aws:iam::aws:policy/AWSCodePipelineCustomActionAccess" =>
      .aWSCodePipelineCustomActionAccess,
    "arn:aws:iam::aws:policy/AWSCodePipeline_FullAccess" =>
      .codePipelineFullAccess,
    "arn:aws:iam::aws:policy/AWSCodePipeline_ReadOnlyAccess" =>
      .codePipelineReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSCodeStarFullAccess" => .aWSCodeStarFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSCodeStarNotificationsServiceRolePolicy" =>
      .aWSCodeStarNotificationsServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSCodeStarServiceRole" =>
      .aWSCodeStarServiceRole,
    "arn:aws:iam::aws:policy/service-role/AWS_ConfigRole" => .aWSConfigRole,
    "arn:aws:iam::aws:policy/AWSCompromisedKeyQuarantine" =>
      .aWSCompromisedKeyQuarantine,
    "arn:aws:iam::aws:policy/AWSCompromisedKeyQuarantineV2" =>
      .aWSCompromisedKeyQuarantineV2,
    "arn:aws:iam::aws:policy/aws-service-role/AWSConfigMultiAccountSetupPolicy" =>
      .aWSConfigMultiAccountSetupPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSConfigRemediationServiceRolePolicy" =>
      .aWSConfigRemediationServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSConfigRoleForOrganizations" =>
      .aWSConfigRoleForOrganizations,
    "arn:aws:iam::aws:policy/service-role/AWSConfigRulesExecutionRole" =>
      .aWSConfigRulesExecutionRole,
    "arn:aws:iam::aws:policy/aws-service-role/AWSConfigServiceRolePolicy" =>
      .aWSConfigServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSConfigUserAccess" => .aWSConfigUserAccess,
    "arn:aws:iam::aws:policy/AWSConnector" => .aWSConnector,
    "arn:aws:iam::aws:policy/aws-service-role/AWSControlTowerAccountServiceRolePolicy" =>
      .aWSControlTowerAccountServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSControlTowerServiceRolePolicy" =>
      .aWSControlTowerServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSCostAndUsageReportAutomationPolicy" =>
      .aWSCostAndUsageReportAutomationPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSDMSFleetAdvisorServiceRolePolicy" =>
      .aWSDMSFleetAdvisorServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSDMSServerlessServiceRolePolicy" =>
      .aWSDMSServerlessServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSDataExchangeFullAccess" =>
      .aWSDataExchangeFullAccess,
    "arn:aws:iam::aws:policy/AWSDataExchangeProviderFullAccess" =>
      .aWSDataExchangeProviderFullAccess,
    "arn:aws:iam::aws:policy/AWSDataExchangeReadOnly" =>
      .aWSDataExchangeReadOnly,
    "arn:aws:iam::aws:policy/AWSDataExchangeSubscriberFullAccess" =>
      .aWSDataExchangeSubscriberFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSDataLifecycleManagerSSMFullAccess" =>
      .aWSDataLifecycleManagerSSMFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSDataLifecycleManagerServiceRole" =>
      .aWSDataLifecycleManagerServiceRole,
    "arn:aws:iam::aws:policy/service-role/AWSDataLifecycleManagerServiceRoleForAMIManagement" =>
      .aWSDataLifecycleManagerServiceRoleForAMIManagement,
    "arn:aws:iam::aws:policy/AWSDataPipeline_FullAccess" =>
      .aWSDataPipelineFullAccess,
    "arn:aws:iam::aws:policy/AWSDataPipeline_PowerUser" =>
      .aWSDataPipelinePowerUser,
    "arn:aws:iam::aws:policy/aws-service-role/AWSDataSyncDiscoveryServiceRolePolicy" =>
      .aWSDataSyncDiscoveryServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSDataSyncFullAccess" => .aWSDataSyncFullAccess,
    "arn:aws:iam::aws:policy/AWSDataSyncReadOnlyAccess" =>
      .aWSDataSyncReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSDeepLensLambdaFunctionAccessPolicy" =>
      .aWSDeepLensLambdaFunctionAccessPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSDeepLensServiceRolePolicy" =>
      .aWSDeepLensServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSDeepRacerAccountAdminAccess" =>
      .aWSDeepRacerAccountAdminAccess,
    "arn:aws:iam::aws:policy/AWSDeepRacerCloudFormationAccessPolicy" =>
      .aWSDeepRacerCloudFormationAccessPolicy,
    "arn:aws:iam::aws:policy/AWSDeepRacerDefaultMultiUserAccess" =>
      .aWSDeepRacerDefaultMultiUserAccess,
    "arn:aws:iam::aws:policy/AWSDeepRacerFullAccess" => .aWSDeepRacerFullAccess,
    "arn:aws:iam::aws:policy/AWSDeepRacerRoboMakerAccessPolicy" =>
      .aWSDeepRacerRoboMakerAccessPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSDeepRacerServiceRolePolicy" =>
      .aWSDeepRacerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSDenyAll" => .aWSDenyAll,
    "arn:aws:iam::aws:policy/AWSDeviceFarmFullAccess" =>
      .aWSDeviceFarmFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSDeviceFarmServiceRolePolicy" =>
      .aWSDeviceFarmServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSDeviceFarmTestGridServiceRolePolicy" =>
      .aWSDeviceFarmTestGridServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSDirectConnectFullAccess" =>
      .aWSDirectConnectFullAccess,
    "arn:aws:iam::aws:policy/AWSDirectConnectReadOnlyAccess" =>
      .aWSDirectConnectReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSDirectConnectServiceRolePolicy" =>
      .aWSDirectConnectServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSDirectoryServiceFullAccess" =>
      .aWSDirectoryServiceFullAccess,
    "arn:aws:iam::aws:policy/AWSDirectoryServiceReadOnlyAccess" =>
      .aWSDirectoryServiceReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSDiscoveryContinuousExportFirehosePolicy" =>
      .aWSDiscoveryContinuousExportFirehosePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSEC2CapacityReservationFleetRolePolicy" =>
      .aWSEC2CapacityReservationFleetRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSEC2FleetServiceRolePolicy" =>
      .aWSEC2FleetServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSEC2SpotFleetServiceRolePolicy" =>
      .aWSEC2SpotFleetServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSEC2SpotServiceRolePolicy" =>
      .aWSEC2SpotServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSECRPullThroughCache_ServiceRolePolicy" =>
      .aWSECRPullThroughCacheServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkCustomPlatformforEC2Role" =>
      .aWSElasticBeanstalkCustomPlatformforEC2Role,
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkEnhancedHealth" =>
      .aWSElasticBeanstalkEnhancedHealth,
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticBeanstalkMaintenance" =>
      .aWSElasticBeanstalkMaintenance,
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkManagedUpdatesCustomerRolePolicy" =>
      .aWSElasticBeanstalkManagedUpdatesCustomerRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticBeanstalkManagedUpdatesServiceRolePolicy" =>
      .aWSElasticBeanstalkManagedUpdatesServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkMulticontainerDocker" =>
      .aWSElasticBeanstalkMulticontainerDocker,
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkReadOnly" =>
      .aWSElasticBeanstalkReadOnly,
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleCWL" =>
      .aWSElasticBeanstalkRoleCWL,
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleCore" =>
      .aWSElasticBeanstalkRoleCore,
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleECS" =>
      .aWSElasticBeanstalkRoleECS,
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleRDS" =>
      .aWSElasticBeanstalkRoleRDS,
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleSNS" =>
      .aWSElasticBeanstalkRoleSNS,
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkRoleWorkerTier" =>
      .aWSElasticBeanstalkRoleWorkerTier,
    "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkService" =>
      .aWSElasticBeanstalkService,
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticBeanstalkServiceRolePolicy" =>
      .aWSElasticBeanstalkServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkWebTier" =>
      .aWSElasticBeanstalkWebTier,
    "arn:aws:iam::aws:policy/AWSElasticBeanstalkWorkerTier" =>
      .aWSElasticBeanstalkWorkerTier,
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryAgentInstallationPolicy" =>
      .aWSElasticDisasterRecoveryAgentInstallationPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryAgentPolicy" =>
      .aWSElasticDisasterRecoveryAgentPolicy,
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryConsoleFullAccess" =>
      .aWSElasticDisasterRecoveryConsoleFullAccess,
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryConsoleFullAccess_v2" =>
      .aWSElasticDisasterRecoveryConsoleFullAccessV2,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryConversionServerPolicy" =>
      .aWSElasticDisasterRecoveryConversionServerPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryCrossAccountReplicationPolicy" =>
      .aWSElasticDisasterRecoveryCrossAccountReplicationPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryEc2InstancePolicy" =>
      .aWSElasticDisasterRecoveryEc2InstancePolicy,
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryFailbackInstallationPolicy" =>
      .aWSElasticDisasterRecoveryFailbackInstallationPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryFailbackPolicy" =>
      .aWSElasticDisasterRecoveryFailbackPolicy,
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryLaunchActionsPolicy" =>
      .aWSElasticDisasterRecoveryLaunchActionsPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryNetworkReplicationPolicy" =>
      .aWSElasticDisasterRecoveryNetworkReplicationPolicy,
    "arn:aws:iam::aws:policy/AWSElasticDisasterRecoveryReadOnlyAccess" =>
      .aWSElasticDisasterRecoveryReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryRecoveryInstancePolicy" =>
      .aWSElasticDisasterRecoveryRecoveryInstancePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryReplicationServerPolicy" =>
      .aWSElasticDisasterRecoveryReplicationServerPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticDisasterRecoveryServiceRolePolicy" =>
      .aWSElasticDisasterRecoveryServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryStagingAccountPolicy" =>
      .aWSElasticDisasterRecoveryStagingAccountPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSElasticDisasterRecoveryStagingAccountPolicy_v2" =>
      .aWSElasticDisasterRecoveryStagingAccountPolicyV2,
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticLoadBalancingClassicServiceRolePolicy" =>
      .aWSElasticLoadBalancingClassicServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSElasticLoadBalancingServiceRolePolicy" =>
      .aWSElasticLoadBalancingServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSElementalMediaConvertFullAccess" =>
      .aWSElementalMediaConvertFullAccess,
    "arn:aws:iam::aws:policy/AWSElementalMediaConvertReadOnly" =>
      .aWSElementalMediaConvertReadOnly,
    "arn:aws:iam::aws:policy/AWSElementalMediaLiveFullAccess" =>
      .aWSElementalMediaLiveFullAccess,
    "arn:aws:iam::aws:policy/AWSElementalMediaLiveReadOnly" =>
      .aWSElementalMediaLiveReadOnly,
    "arn:aws:iam::aws:policy/AWSElementalMediaPackageFullAccess" =>
      .aWSElementalMediaPackageFullAccess,
    "arn:aws:iam::aws:policy/AWSElementalMediaPackageReadOnly" =>
      .aWSElementalMediaPackageReadOnly,
    "arn:aws:iam::aws:policy/AWSElementalMediaPackageV2FullAccess" =>
      .aWSElementalMediaPackageV2FullAccess,
    "arn:aws:iam::aws:policy/AWSElementalMediaPackageV2ReadOnly" =>
      .aWSElementalMediaPackageV2ReadOnly,
    "arn:aws:iam::aws:policy/AWSElementalMediaStoreFullAccess" =>
      .aWSElementalMediaStoreFullAccess,
    "arn:aws:iam::aws:policy/AWSElementalMediaStoreReadOnly" =>
      .aWSElementalMediaStoreReadOnly,
    "arn:aws:iam::aws:policy/AWSElementalMediaTailorFullAccess" =>
      .aWSElementalMediaTailorFullAccess,
    "arn:aws:iam::aws:policy/AWSElementalMediaTailorReadOnly" =>
      .aWSElementalMediaTailorReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AWSEnhancedClassicNetworkingMangementPolicy" =>
      .aWSEnhancedClassicNetworkingMangementPolicy,
    "arn:aws:iam::aws:policy/AWSEntityResolutionConsoleFullAccess" =>
      .aWSEntityResolutionConsoleFullAccess,
    "arn:aws:iam::aws:policy/AWSEntityResolutionConsoleReadOnlyAccess" =>
      .aWSEntityResolutionConsoleReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSFMAdminFullAccess" => .aWSFMAdminFullAccess,
    "arn:aws:iam::aws:policy/AWSFMAdminReadOnlyAccess" =>
      .aWSFMAdminReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSFMMemberReadOnlyAccess" =>
      .aWSFMMemberReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorEC2Access" =>
      .aWSFaultInjectionSimulatorEC2Access,
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorECSAccess" =>
      .aWSFaultInjectionSimulatorECSAccess,
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorEKSAccess" =>
      .aWSFaultInjectionSimulatorEKSAccess,
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorNetworkAccess" =>
      .aWSFaultInjectionSimulatorNetworkAccess,
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorRDSAccess" =>
      .aWSFaultInjectionSimulatorRDSAccess,
    "arn:aws:iam::aws:policy/service-role/AWSFaultInjectionSimulatorSSMAccess" =>
      .aWSFaultInjectionSimulatorSSMAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSFinSpaceServiceRolePolicy" =>
      .aWSFinSpaceServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSForWordPressPluginPolicy" =>
      .aWSForWordPressPluginPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSGitSyncServiceRolePolicy" =>
      .aWSGitSyncServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSGlobalAcceleratorSLRPolicy" =>
      .aWSGlobalAcceleratorSLRPolicy,
    "arn:aws:iam::aws:policy/AWSGlueConsoleFullAccess" =>
      .aWSGlueConsoleFullAccess,
    "arn:aws:iam::aws:policy/AWSGlueConsoleSageMakerNotebookFullAccess" =>
      .aWSGlueConsoleSageMakerNotebookFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSGlueDataBrewServiceRole" =>
      .aWSGlueDataBrewServiceRole,
    "arn:aws:iam::aws:policy/AWSGlueSchemaRegistryFullAccess" =>
      .aWSGlueSchemaRegistryFullAccess,
    "arn:aws:iam::aws:policy/AWSGlueSchemaRegistryReadonlyAccess" =>
      .aWSGlueSchemaRegistryReadonlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSGlueServiceNotebookRole" =>
      .aWSGlueServiceNotebookRole,
    "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole" =>
      .aWSGlueServiceRole,
    "arn:aws:iam::aws:policy/AWSGrafanaAccountAdministrator" =>
      .aWSGrafanaAccountAdministrator,
    "arn:aws:iam::aws:policy/AWSGrafanaConsoleReadOnlyAccess" =>
      .aWSGrafanaConsoleReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSGrafanaWorkspacePermissionManagement" =>
      .aWSGrafanaWorkspacePermissionManagement,
    "arn:aws:iam::aws:policy/AWSGrafanaWorkspacePermissionManagementV2" =>
      .aWSGrafanaWorkspacePermissionManagementV2,
    "arn:aws:iam::aws:policy/AWSGreengrassFullAccess" =>
      .aWSGreengrassFullAccess,
    "arn:aws:iam::aws:policy/AWSGreengrassReadOnlyAccess" =>
      .aWSGreengrassReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSGreengrassResourceAccessRolePolicy" =>
      .aWSGreengrassResourceAccessRolePolicy,
    "arn:aws:iam::aws:policy/AWSGroundStationAgentInstancePolicy" =>
      .aWSGroundStationAgentInstancePolicy,
    "arn:aws:iam::aws:policy/AWSHealthFullAccess" => .aWSHealthFullAccess,
    "arn:aws:iam::aws:policy/AWSHealthImagingFullAccess" =>
      .aWSHealthImagingFullAccess,
    "arn:aws:iam::aws:policy/AWSHealthImagingReadOnlyAccess" =>
      .aWSHealthImagingReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSHealth_EventProcessorServiceRolePolicy" =>
      .aWSHealthEventProcessorServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSIAMIdentityCenterAllowListForIdentityContext" =>
      .aWSIAMIdentityCenterAllowListForIdentityContext,
    "arn:aws:iam::aws:policy/aws-service-role/AWSIPAMServiceRolePolicy" =>
      .aWSIPAMServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSIQContractServiceRolePolicy" =>
      .aWSIQContractServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSIQFullAccess" => .aWSIQFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSIQPermissionServiceRolePolicy" =>
      .aWSIQPermissionServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSIdentitySyncFullAccess" =>
      .aWSIdentitySyncFullAccess,
    "arn:aws:iam::aws:policy/AWSIdentitySyncReadOnlyAccess" =>
      .aWSIdentitySyncReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSImageBuilderFullAccess" =>
      .aWSImageBuilderFullAccess,
    "arn:aws:iam::aws:policy/AWSImageBuilderReadOnlyAccess" =>
      .aWSImageBuilderReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSImportExportFullAccess" =>
      .aWSImportExportFullAccess,
    "arn:aws:iam::aws:policy/AWSImportExportReadOnlyAccess" =>
      .aWSImportExportReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSIncidentManagerIncidentAccessServiceRolePolicy" =>
      .aWSIncidentManagerIncidentAccessServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSIncidentManagerResolverAccess" =>
      .aWSIncidentManagerResolverAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSIncidentManagerServiceRolePolicy" =>
      .aWSIncidentManagerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSIoT1ClickFullAccess" => .aWSIoT1ClickFullAccess,
    "arn:aws:iam::aws:policy/AWSIoT1ClickReadOnlyAccess" =>
      .aWSIoT1ClickReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSIoTAnalyticsFullAccess" =>
      .aWSIoTAnalyticsFullAccess,
    "arn:aws:iam::aws:policy/AWSIoTAnalyticsReadOnlyAccess" =>
      .aWSIoTAnalyticsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSIoTConfigAccess" => .aWSIoTConfigAccess,
    "arn:aws:iam::aws:policy/AWSIoTConfigReadOnlyAccess" =>
      .aWSIoTConfigReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSIoTDataAccess" => .aWSIoTDataAccess,
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderAddThingsToThingGroupMitigationAction" =>
      .aWSIoTDeviceDefenderAddThingsToThingGroupMitigationAction,
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderAudit" =>
      .aWSIoTDeviceDefenderAudit,
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderEnableIoTLoggingMitigationAction" =>
      .aWSIoTDeviceDefenderEnableIoTLoggingMitigationAction,
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderPublishFindingsToSNSMitigationAction" =>
      .aWSIoTDeviceDefenderPublishFindingsToSNSMitigationAction,
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderReplaceDefaultPolicyMitigationAction" =>
      .aWSIoTDeviceDefenderReplaceDefaultPolicyMitigationAction,
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderUpdateCACertMitigationAction" =>
      .aWSIoTDeviceDefenderUpdateCACertMitigationAction,
    "arn:aws:iam::aws:policy/service-role/AWSIoTDeviceDefenderUpdateDeviceCertMitigationAction" =>
      .aWSIoTDeviceDefenderUpdateDeviceCertMitigationAction,
    "arn:aws:iam::aws:policy/AWSIoTDeviceTesterForFreeRTOSFullAccess" =>
      .aWSIoTDeviceTesterForFreeRTOSFullAccess,
    "arn:aws:iam::aws:policy/AWSIoTDeviceTesterForGreengrassFullAccess" =>
      .aWSIoTDeviceTesterForGreengrassFullAccess,
    "arn:aws:iam::aws:policy/AWSIoTEventsFullAccess" => .aWSIoTEventsFullAccess,
    "arn:aws:iam::aws:policy/AWSIoTEventsReadOnlyAccess" =>
      .aWSIoTEventsReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSIoTFleetHubFederationAccess" =>
      .aWSIoTFleetHubFederationAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSIoTFleetwiseServiceRolePolicy" =>
      .aWSIoTFleetwiseServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSIoTFullAccess" => .aWSIoTFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSIoTLogging" => .aWSIoTLogging,
    "arn:aws:iam::aws:policy/service-role/AWSIoTOTAUpdate" => .aWSIoTOTAUpdate,
    "arn:aws:iam::aws:policy/service-role/AWSIoTRuleActions" =>
      .aWSIoTRuleActions,
    "arn:aws:iam::aws:policy/AWSIoTSiteWiseConsoleFullAccess" =>
      .aWSIoTSiteWiseConsoleFullAccess,
    "arn:aws:iam::aws:policy/AWSIoTSiteWiseFullAccess" =>
      .aWSIoTSiteWiseFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSIoTSiteWiseMonitorPortalAccess" =>
      .aWSIoTSiteWiseMonitorPortalAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSIoTSiteWiseMonitorServiceRolePolicy" =>
      .aWSIoTSiteWiseMonitorServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSIoTSiteWiseReadOnlyAccess" =>
      .aWSIoTSiteWiseReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSIoTThingsRegistration" =>
      .aWSIoTThingsRegistration,
    "arn:aws:iam::aws:policy/aws-service-role/AWSIoTTwinMakerServiceRolePolicy" =>
      .aWSIoTTwinMakerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSIoTWirelessDataAccess" =>
      .aWSIoTWirelessDataAccess,
    "arn:aws:iam::aws:policy/AWSIoTWirelessFullAccess" =>
      .aWSIoTWirelessFullAccess,
    "arn:aws:iam::aws:policy/AWSIoTWirelessFullPublishAccess" =>
      .aWSIoTWirelessFullPublishAccess,
    "arn:aws:iam::aws:policy/AWSIoTWirelessGatewayCertManager" =>
      .aWSIoTWirelessGatewayCertManager,
    "arn:aws:iam::aws:policy/AWSIoTWirelessLogging" => .aWSIoTWirelessLogging,
    "arn:aws:iam::aws:policy/AWSIoTWirelessReadOnlyAccess" =>
      .aWSIoTWirelessReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSIotRoboRunnerFullAccess" =>
      .aWSIotRoboRunnerFullAccess,
    "arn:aws:iam::aws:policy/AWSIotRoboRunnerReadOnly" =>
      .aWSIotRoboRunnerReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AWSIotRoboRunnerServiceRolePolicy" =>
      .aWSIotRoboRunnerServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSKeyManagementServiceCustomKeyStoresServiceRolePolicy" =>
      .aWSKeyManagementServiceCustomKeyStoresServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSKeyManagementServiceMultiRegionKeysServiceRolePolicy" =>
      .aWSKeyManagementServiceMultiRegionKeysServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSKeyManagementServicePowerUser" =>
      .aWSKeyManagementServicePowerUser,
    "arn:aws:iam::aws:policy/AWSLakeFormationCrossAccountManager" =>
      .aWSLakeFormationCrossAccountManager,
    "arn:aws:iam::aws:policy/AWSLakeFormationDataAdmin" =>
      .aWSLakeFormationDataAdmin,
    "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole" =>
      .aWSLambdaBasicExecutionRole,
    "arn:aws:iam::aws:policy/service-role/AWSLambdaDynamoDBExecutionRole" =>
      .aWSLambdaDynamoDBExecutionRole,
    "arn:aws:iam::aws:policy/service-role/AWSLambdaENIManagementAccess" =>
      .aWSLambdaENIManagementAccess,
    "arn:aws:iam::aws:policy/AWSLambdaExecute" => .aWSLambdaExecute,
    "arn:aws:iam::aws:policy/AWSLambda_FullAccess" => .lambdaFullAccess,
    "arn:aws:iam::aws:policy/AWSLambdaInvocation-DynamoDB" =>
      .aWSLambdaInvocationDynamoDB,
    "arn:aws:iam::aws:policy/service-role/AWSLambdaKinesisExecutionRole" =>
      .aWSLambdaKinesisExecutionRole,
    "arn:aws:iam::aws:policy/AWSLambda_ReadOnlyAccess" => .lambdaReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AWSLambdaMSKExecutionRole" =>
      .aWSLambdaMSKExecutionRole,
    "arn:aws:iam::aws:policy/aws-service-role/AWSLambdaReplicator" =>
      .aWSLambdaReplicator,
    "arn:aws:iam::aws:policy/service-role/AWSLambdaRole" => .aWSLambdaRole,
    "arn:aws:iam::aws:policy/service-role/AWSLambdaSQSQueueExecutionRole" =>
      .aWSLambdaSQSQueueExecutionRole,
    "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole" =>
      .aWSLambdaVPCAccessExecutionRole,
    "arn:aws:iam::aws:policy/service-role/AWSLicenseManagerConsumptionPolicy" =>
      .aWSLicenseManagerConsumptionPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerLinuxSubscriptionsServiceRolePolicy" =>
      .aWSLicenseManagerLinuxSubscriptionsServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerMasterAccountRolePolicy" =>
      .aWSLicenseManagerMasterAccountRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerMemberAccountRolePolicy" =>
      .aWSLicenseManagerMemberAccountRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerServiceRolePolicy" =>
      .aWSLicenseManagerServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSLicenseManagerUserSubscriptionsServiceRolePolicy" =>
      .aWSLicenseManagerUserSubscriptionsServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSM2ServicePolicy" =>
      .aWSM2ServicePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSMSKReplicatorExecutionRole" =>
      .aWSMSKReplicatorExecutionRole,
    "arn:aws:iam::aws:policy/aws-service-role/AWSManagedServicesDeploymentToolkitPolicy" =>
      .aWSManagedServicesDeploymentToolkitPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSManagedServices_ContactsServiceRolePolicy" =>
      .aWSManagedServicesContactsServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSManagedServices_DetectiveControlsConfig_ServiceRolePolicy" =>
      .aWSManagedServicesDetectiveControlsConfigServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSManagedServices_EventsServiceRolePolicy" =>
      .aWSManagedServicesEventsServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSMarketplaceAmiIngestion" =>
      .aWSMarketplaceAmiIngestion,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMarketplaceDeploymentServiceRolePolicy" =>
      .aWSMarketplaceDeploymentServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSMarketplaceFullAccess" =>
      .aWSMarketplaceFullAccess,
    "arn:aws:iam::aws:policy/AWSMarketplaceGetEntitlements" =>
      .aWSMarketplaceGetEntitlements,
    "arn:aws:iam::aws:policy/AWSMarketplaceImageBuildFullAccess" =>
      .aWSMarketplaceImageBuildFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMarketplaceLicenseManagementServiceRolePolicy" =>
      .aWSMarketplaceLicenseManagementServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSMarketplaceManageSubscriptions" =>
      .aWSMarketplaceManageSubscriptions,
    "arn:aws:iam::aws:policy/AWSMarketplaceMeteringFullAccess" =>
      .aWSMarketplaceMeteringFullAccess,
    "arn:aws:iam::aws:policy/AWSMarketplaceMeteringRegisterUsage" =>
      .aWSMarketplaceMeteringRegisterUsage,
    "arn:aws:iam::aws:policy/AWSMarketplaceProcurementSystemAdminFullAccess" =>
      .aWSMarketplaceProcurementSystemAdminFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMarketplacePurchaseOrdersServiceRolePolicy" =>
      .aWSMarketplacePurchaseOrdersServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSMarketplaceRead-only" =>
      .aWSMarketplaceReadonly,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMarketplaceResaleAuthorizationServiceRolePolicy" =>
      .aWSMarketplaceResaleAuthorizationServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSMarketplaceSellerFullAccess" =>
      .aWSMarketplaceSellerFullAccess,
    "arn:aws:iam::aws:policy/AWSMarketplaceSellerProductsFullAccess" =>
      .aWSMarketplaceSellerProductsFullAccess,
    "arn:aws:iam::aws:policy/AWSMarketplaceSellerProductsReadOnly" =>
      .aWSMarketplaceSellerProductsReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMediaConnectServicePolicy" =>
      .aWSMediaConnectServicePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMediaTailorServiceRolePolicy" =>
      .aWSMediaTailorServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSMigrationHubDMSAccess" =>
      .aWSMigrationHubDMSAccess,
    "arn:aws:iam::aws:policy/service-role/AWSMigrationHubDiscoveryAccess" =>
      .aWSMigrationHubDiscoveryAccess,
    "arn:aws:iam::aws:policy/AWSMigrationHubFullAccess" =>
      .aWSMigrationHubFullAccess,
    "arn:aws:iam::aws:policy/AWSMigrationHubOrchestratorConsoleFullAccess" =>
      .aWSMigrationHubOrchestratorConsoleFullAccess,
    "arn:aws:iam::aws:policy/AWSMigrationHubOrchestratorInstanceRolePolicy" =>
      .aWSMigrationHubOrchestratorInstanceRolePolicy,
    "arn:aws:iam::aws:policy/AWSMigrationHubOrchestratorPlugin" =>
      .aWSMigrationHubOrchestratorPlugin,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMigrationHubOrchestratorServiceRolePolicy" =>
      .aWSMigrationHubOrchestratorServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSMigrationHubRefactorSpaces-EnvironmentsWithoutBridgesFullAccess" =>
      .aWSMigrationHubRefactorSpacesEnvironmentsWithoutBridgesFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSMigrationHubRefactorSpaces-SSMAutomationPolicy" =>
      .aWSMigrationHubRefactorSpacesSSMAutomationPolicy,
    "arn:aws:iam::aws:policy/AWSMigrationHubRefactorSpacesFullAccess" =>
      .aWSMigrationHubRefactorSpacesFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMigrationHubRefactorSpacesServiceRolePolicy" =>
      .aWSMigrationHubRefactorSpacesServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSMigrationHubSMSAccess" =>
      .aWSMigrationHubSMSAccess,
    "arn:aws:iam::aws:policy/AWSMigrationHubStrategyCollector" =>
      .aWSMigrationHubStrategyCollector,
    "arn:aws:iam::aws:policy/AWSMigrationHubStrategyConsoleFullAccess" =>
      .aWSMigrationHubStrategyConsoleFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSMigrationHubStrategyServiceRolePolicy" =>
      .aWSMigrationHubStrategyServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSNetworkFirewallServiceRolePolicy" =>
      .aWSNetworkFirewallServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSNetworkManagerCloudWANServiceRolePolicy" =>
      .aWSNetworkManagerCloudWANServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSNetworkManagerFullAccess" =>
      .aWSNetworkManagerFullAccess,
    "arn:aws:iam::aws:policy/AWSNetworkManagerReadOnlyAccess" =>
      .aWSNetworkManagerReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSNetworkManagerServiceRolePolicy" =>
      .aWSNetworkManagerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSOrganizationsFullAccess" =>
      .aWSOrganizationsFullAccess,
    "arn:aws:iam::aws:policy/AWSOrganizationsReadOnlyAccess" =>
      .aWSOrganizationsReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSOrganizationsServiceTrustPolicy" =>
      .aWSOrganizationsServiceTrustPolicy,
    "arn:aws:iam::aws:policy/AWSOutpostsAuthorizeServerPolicy" =>
      .aWSOutpostsAuthorizeServerPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSOutpostsServiceRolePolicy" =>
      .aWSOutpostsServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaApplianceRolePolicy" =>
      .aWSPanoramaApplianceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaApplianceServiceRolePolicy" =>
      .aWSPanoramaApplianceServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSPanoramaFullAccess" => .aWSPanoramaFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaGreengrassGroupRolePolicy" =>
      .aWSPanoramaGreengrassGroupRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaSageMakerRolePolicy" =>
      .aWSPanoramaSageMakerRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSPanoramaServiceLinkedRolePolicy" =>
      .aWSPanoramaServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSPanoramaServiceRolePolicy" =>
      .aWSPanoramaServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSPriceListServiceFullAccess" =>
      .aWSPriceListServiceFullAccess,
    "arn:aws:iam::aws:policy/AWSPrivateCAAuditor" => .aWSPrivateCAAuditor,
    "arn:aws:iam::aws:policy/AWSPrivateCAFullAccess" => .aWSPrivateCAFullAccess,
    "arn:aws:iam::aws:policy/AWSPrivateCAPrivilegedUser" =>
      .aWSPrivateCAPrivilegedUser,
    "arn:aws:iam::aws:policy/AWSPrivateCAReadOnly" => .aWSPrivateCAReadOnly,
    "arn:aws:iam::aws:policy/AWSPrivateCAUser" => .aWSPrivateCAUser,
    "arn:aws:iam::aws:policy/AWSPrivateMarketplaceAdminFullAccess" =>
      .aWSPrivateMarketplaceAdminFullAccess,
    "arn:aws:iam::aws:policy/AWSPrivateMarketplaceRequests" =>
      .aWSPrivateMarketplaceRequests,
    "arn:aws:iam::aws:policy/aws-service-role/AWSPrivateNetworksServiceRolePolicy" =>
      .aWSPrivateNetworksServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSProtonCodeBuildProvisioningBasicAccess" =>
      .aWSProtonCodeBuildProvisioningBasicAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSProtonCodeBuildProvisioningServiceRolePolicy" =>
      .aWSProtonCodeBuildProvisioningServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSProtonDeveloperAccess" =>
      .aWSProtonDeveloperAccess,
    "arn:aws:iam::aws:policy/AWSProtonFullAccess" => .aWSProtonFullAccess,
    "arn:aws:iam::aws:policy/AWSProtonReadOnlyAccess" =>
      .aWSProtonReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSProtonServiceGitSyncServiceRolePolicy" =>
      .aWSProtonServiceGitSyncServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSProtonSyncServiceRolePolicy" =>
      .aWSProtonSyncServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSPurchaseOrdersServiceRolePolicy" =>
      .aWSPurchaseOrdersServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightDescribeRDS" =>
      .aWSQuickSightDescribeRDS,
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightDescribeRedshift" =>
      .aWSQuickSightDescribeRedshift,
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightElasticsearchPolicy" =>
      .aWSQuickSightElasticsearchPolicy,
    "arn:aws:iam::aws:policy/AWSQuickSightIoTAnalyticsAccess" =>
      .aWSQuickSightIoTAnalyticsAccess,
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightListIAM" =>
      .aWSQuickSightListIAM,
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightSageMakerPolicy" =>
      .aWSQuickSightSageMakerPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSQuickSightTimestreamPolicy" =>
      .aWSQuickSightTimestreamPolicy,
    "arn:aws:iam::aws:policy/service-role/AWSQuicksightAthenaAccess" =>
      .aWSQuicksightAthenaAccess,
    "arn:aws:iam::aws:policy/service-role/AWSQuicksightOpenSearchPolicy" =>
      .aWSQuicksightOpenSearchPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSReachabilityAnalyzerServiceRolePolicy" =>
      .aWSReachabilityAnalyzerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSRefactoringToolkitFullAccess" =>
      .aWSRefactoringToolkitFullAccess,
    "arn:aws:iam::aws:policy/AWSRefactoringToolkitSidecarPolicy" =>
      .aWSRefactoringToolkitSidecarPolicy,
    "arn:aws:iam::aws:policy/AWSRepostSpaceSupportOperationsPolicy" =>
      .aWSRepostSpaceSupportOperationsPolicy,
    "arn:aws:iam::aws:policy/AWSResilienceHubAsssessmentExecutionPolicy" =>
      .aWSResilienceHubAsssessmentExecutionPolicy,
    "arn:aws:iam::aws:policy/AWSResourceAccessManagerFullAccess" =>
      .aWSResourceAccessManagerFullAccess,
    "arn:aws:iam::aws:policy/AWSResourceAccessManagerReadOnlyAccess" =>
      .aWSResourceAccessManagerReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSResourceAccessManagerResourceShareParticipantAccess" =>
      .aWSResourceAccessManagerResourceShareParticipantAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSResourceAccessManagerServiceRolePolicy" =>
      .aWSResourceAccessManagerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSResourceExplorerFullAccess" =>
      .aWSResourceExplorerFullAccess,
    "arn:aws:iam::aws:policy/AWSResourceExplorerOrganizationsAccess" =>
      .aWSResourceExplorerOrganizationsAccess,
    "arn:aws:iam::aws:policy/AWSResourceExplorerReadOnlyAccess" =>
      .aWSResourceExplorerReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSResourceExplorerServiceRolePolicy" =>
      .aWSResourceExplorerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSResourceGroupsReadOnlyAccess" =>
      .aWSResourceGroupsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSRoboMakerReadOnlyAccess" =>
      .aWSRoboMakerReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSRoboMakerServicePolicy" =>
      .aWSRoboMakerServicePolicy,
    "arn:aws:iam::aws:policy/AWSRoboMakerServiceRolePolicy" =>
      .aWSRoboMakerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSRoboMaker_FullAccess" =>
      .aWSRoboMakerFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSRolesAnywhereServicePolicy" =>
      .aWSRolesAnywhereServicePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSS3OnOutpostsServiceRolePolicy" =>
      .aWSS3OnOutpostsServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSSSMForSAPServiceLinkedRolePolicy" =>
      .aWSSSMForSAPServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSSSMOpsInsightsServiceRolePolicy" =>
      .aWSSSMOpsInsightsServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSSSODirectoryAdministrator" =>
      .aWSSSODirectoryAdministrator,
    "arn:aws:iam::aws:policy/AWSSSODirectoryReadOnly" =>
      .aWSSSODirectoryReadOnly,
    "arn:aws:iam::aws:policy/AWSSSOMasterAccountAdministrator" =>
      .aWSSSOMasterAccountAdministrator,
    "arn:aws:iam::aws:policy/AWSSSOMemberAccountAdministrator" =>
      .aWSSSOMemberAccountAdministrator,
    "arn:aws:iam::aws:policy/AWSSSOReadOnly" => .aWSSSOReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AWSSSOServiceRolePolicy" =>
      .aWSSSOServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSSavingsPlansFullAccess" =>
      .aWSSavingsPlansFullAccess,
    "arn:aws:iam::aws:policy/AWSSavingsPlansReadOnlyAccess" =>
      .aWSSavingsPlansReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSSecurityHubFullAccess" =>
      .aWSSecurityHubFullAccess,
    "arn:aws:iam::aws:policy/AWSSecurityHubOrganizationsAccess" =>
      .aWSSecurityHubOrganizationsAccess,
    "arn:aws:iam::aws:policy/AWSSecurityHubReadOnlyAccess" =>
      .aWSSecurityHubReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSSecurityHubServiceRolePolicy" =>
      .aWSSecurityHubServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSServiceCatalogAdminFullAccess" =>
      .aWSServiceCatalogAdminFullAccess,
    "arn:aws:iam::aws:policy/AWSServiceCatalogAdminReadOnlyAccess" =>
      .aWSServiceCatalogAdminReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSServiceCatalogAppRegistryFullAccess" =>
      .aWSServiceCatalogAppRegistryFullAccess,
    "arn:aws:iam::aws:policy/AWSServiceCatalogAppRegistryReadOnlyAccess" =>
      .aWSServiceCatalogAppRegistryReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceCatalogAppRegistryServiceRolePolicy" =>
      .aWSServiceCatalogAppRegistryServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSServiceCatalogEndUserFullAccess" =>
      .aWSServiceCatalogEndUserFullAccess,
    "arn:aws:iam::aws:policy/AWSServiceCatalogEndUserReadOnlyAccess" =>
      .aWSServiceCatalogEndUserReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceCatalogOrgsDataSyncServiceRolePolicy" =>
      .aWSServiceCatalogOrgsDataSyncServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceCatalogSyncServiceRolePolicy" =>
      .aWSServiceCatalogSyncServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForAmazonEKSNodegroup" =>
      .aWSServiceRoleForAmazonEKSNodegroup,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCloudWatchAlarmsActionSSMServiceRolePolicy" =>
      .aWSServiceRoleForCloudWatchAlarmsActionSSMServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCloudWatchMetrics_DbPerfInsightsServiceRolePolicy" =>
      .aWSServiceRoleForCloudWatchMetricsDbPerfInsightsServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCodeGuru-Profiler" =>
      .aWSServiceRoleForCodeGuruProfiler,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCodeWhispererPolicy" =>
      .aWSServiceRoleForCodeWhispererPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForEC2ScheduledInstances" =>
      .aWSServiceRoleForEC2ScheduledInstances,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForGroundStationDataflowEndpointGroupPolicy" =>
      .aWSServiceRoleForGroundStationDataflowEndpointGroupPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForImageBuilder" =>
      .aWSServiceRoleForImageBuilder,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForIoTSiteWise" =>
      .aWSServiceRoleForIoTSiteWise,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForLogDeliveryPolicy" =>
      .aWSServiceRoleForLogDeliveryPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForMonitronPolicy" =>
      .aWSServiceRoleForMonitronPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForNeptuneGraphPolicy" =>
      .aWSServiceRoleForNeptuneGraphPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForPrivateMarketplaceAdminPolicy" =>
      .aWSServiceRoleForPrivateMarketplaceAdminPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForSMS" =>
      .aWSServiceRoleForSMS,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRolePolicyForBackupReports" =>
      .aWSServiceRolePolicyForBackupReports,
    "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRolePolicyForBackupRestoreTesting" =>
      .aWSServiceRolePolicyForBackupRestoreTesting,
    "arn:aws:iam::aws:policy/service-role/AWSShieldDRTAccessPolicy" =>
      .aWSShieldDRTAccessPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSShieldServiceRolePolicy" =>
      .aWSShieldServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSStepFunctionsConsoleFullAccess" =>
      .aWSStepFunctionsConsoleFullAccess,
    "arn:aws:iam::aws:policy/AWSStepFunctionsFullAccess" =>
      .aWSStepFunctionsFullAccess,
    "arn:aws:iam::aws:policy/AWSStepFunctionsReadOnlyAccess" =>
      .aWSStepFunctionsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSStorageGatewayFullAccess" =>
      .aWSStorageGatewayFullAccess,
    "arn:aws:iam::aws:policy/AWSStorageGatewayReadOnlyAccess" =>
      .aWSStorageGatewayReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSStorageGatewayServiceRolePolicy" =>
      .aWSStorageGatewayServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AWSSupplyChainFederationAdminAccess" =>
      .aWSSupplyChainFederationAdminAccess,
    "arn:aws:iam::aws:policy/AWSSupportAccess" => .aWSSupportAccess,
    "arn:aws:iam::aws:policy/AWSSupportAppFullAccess" =>
      .aWSSupportAppFullAccess,
    "arn:aws:iam::aws:policy/AWSSupportAppReadOnlyAccess" =>
      .aWSSupportAppReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSSupportPlansFullAccess" =>
      .aWSSupportPlansFullAccess,
    "arn:aws:iam::aws:policy/AWSSupportPlansReadOnlyAccess" =>
      .aWSSupportPlansReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSSupportServiceRolePolicy" =>
      .aWSSupportServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSSystemsManagerAccountDiscoveryServicePolicy" =>
      .aWSSystemsManagerAccountDiscoveryServicePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSSystemsManagerChangeManagementServicePolicy" =>
      .aWSSystemsManagerChangeManagementServicePolicy,
    "arn:aws:iam::aws:policy/AWSSystemsManagerForSAPFullAccess" =>
      .aWSSystemsManagerForSAPFullAccess,
    "arn:aws:iam::aws:policy/AWSSystemsManagerForSAPReadOnlyAccess" =>
      .aWSSystemsManagerForSAPReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSSystemsManagerOpsDataSyncServiceRolePolicy" =>
      .aWSSystemsManagerOpsDataSyncServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSThinkboxAWSPortalAdminPolicy" =>
      .aWSThinkboxAWSPortalAdminPolicy,
    "arn:aws:iam::aws:policy/AWSThinkboxAWSPortalGatewayPolicy" =>
      .aWSThinkboxAWSPortalGatewayPolicy,
    "arn:aws:iam::aws:policy/AWSThinkboxAWSPortalWorkerPolicy" =>
      .aWSThinkboxAWSPortalWorkerPolicy,
    "arn:aws:iam::aws:policy/AWSThinkboxAssetServerPolicy" =>
      .aWSThinkboxAssetServerPolicy,
    "arn:aws:iam::aws:policy/AWSThinkboxDeadlineResourceTrackerAccessPolicy" =>
      .aWSThinkboxDeadlineResourceTrackerAccessPolicy,
    "arn:aws:iam::aws:policy/AWSThinkboxDeadlineResourceTrackerAdminPolicy" =>
      .aWSThinkboxDeadlineResourceTrackerAdminPolicy,
    "arn:aws:iam::aws:policy/AWSThinkboxDeadlineSpotEventPluginAdminPolicy" =>
      .aWSThinkboxDeadlineSpotEventPluginAdminPolicy,
    "arn:aws:iam::aws:policy/AWSThinkboxDeadlineSpotEventPluginWorkerPolicy" =>
      .aWSThinkboxDeadlineSpotEventPluginWorkerPolicy,
    "arn:aws:iam::aws:policy/AWSTransferConsoleFullAccess" =>
      .aWSTransferConsoleFullAccess,
    "arn:aws:iam::aws:policy/AWSTransferFullAccess" => .aWSTransferFullAccess,
    "arn:aws:iam::aws:policy/service-role/AWSTransferLoggingAccess" =>
      .aWSTransferLoggingAccess,
    "arn:aws:iam::aws:policy/AWSTransferReadOnlyAccess" =>
      .aWSTransferReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSTrustedAdvisorPriorityFullAccess" =>
      .aWSTrustedAdvisorPriorityFullAccess,
    "arn:aws:iam::aws:policy/AWSTrustedAdvisorPriorityReadOnlyAccess" =>
      .aWSTrustedAdvisorPriorityReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSTrustedAdvisorReportingServiceRolePolicy" =>
      .aWSTrustedAdvisorReportingServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSTrustedAdvisorServiceRolePolicy" =>
      .aWSTrustedAdvisorServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSUserNotificationsServiceLinkedRolePolicy" =>
      .aWSUserNotificationsServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSVPCS2SVpnServiceRolePolicy" =>
      .aWSVPCS2SVpnServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSVPCTransitGatewayServiceRolePolicy" =>
      .aWSVPCTransitGatewayServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSVPCVerifiedAccessServiceRolePolicy" =>
      .aWSVPCVerifiedAccessServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSVendorInsightsAssessorFullAccess" =>
      .aWSVendorInsightsAssessorFullAccess,
    "arn:aws:iam::aws:policy/AWSVendorInsightsAssessorReadOnly" =>
      .aWSVendorInsightsAssessorReadOnly,
    "arn:aws:iam::aws:policy/AWSVendorInsightsVendorFullAccess" =>
      .aWSVendorInsightsVendorFullAccess,
    "arn:aws:iam::aws:policy/AWSVendorInsightsVendorReadOnly" =>
      .aWSVendorInsightsVendorReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AWSVpcLatticeServiceRolePolicy" =>
      .aWSVpcLatticeServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSWAFConsoleFullAccess" =>
      .aWSWAFConsoleFullAccess,
    "arn:aws:iam::aws:policy/AWSWAFConsoleReadOnlyAccess" =>
      .aWSWAFConsoleReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSWAFFullAccess" => .aWSWAFFullAccess,
    "arn:aws:iam::aws:policy/AWSWAFReadOnlyAccess" => .aWSWAFReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSWellArchitectedDiscoveryServiceRolePolicy" =>
      .aWSWellArchitectedDiscoveryServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSWellArchitectedOrganizationsServiceRolePolicy" =>
      .aWSWellArchitectedOrganizationsServiceRolePolicy,
    "arn:aws:iam::aws:policy/AWSWickrFullAccess" => .aWSWickrFullAccess,
    "arn:aws:iam::aws:policy/AWSXRayDaemonWriteAccess" =>
      .aWSXRayDaemonWriteAccess,
    "arn:aws:iam::aws:policy/AWSXrayCrossAccountSharingConfiguration" =>
      .aWSXrayCrossAccountSharingConfiguration,
    "arn:aws:iam::aws:policy/AWSXrayFullAccess" => .aWSXrayFullAccess,
    "arn:aws:iam::aws:policy/AWSXrayReadOnlyAccess" => .aWSXrayReadOnlyAccess,
    "arn:aws:iam::aws:policy/AWSXrayWriteOnlyAccess" => .aWSXrayWriteOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AWSZonalAutoshiftPracticeRunSLRPolicy" =>
      .aWSZonalAutoshiftPracticeRunSLRPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AWSrePostPrivateCloudWatchAccess" =>
      .aWSrePostPrivateCloudWatchAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AccessAnalyzerServiceRolePolicy" =>
      .accessAnalyzerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AdministratorAccess" => .administratorAccess,
    "arn:aws:iam::aws:policy/AdministratorAccess-AWSElasticBeanstalk" =>
      .administratorAccessAWSElasticBeanstalk,
    "arn:aws:iam::aws:policy/AdministratorAccess-Amplify" =>
      .administratorAccessAmplify,
    "arn:aws:iam::aws:policy/AlexaForBusinessDeviceSetup" =>
      .alexaForBusinessDeviceSetup,
    "arn:aws:iam::aws:policy/AlexaForBusinessFullAccess" =>
      .alexaForBusinessFullAccess,
    "arn:aws:iam::aws:policy/AlexaForBusinessGatewayExecution" =>
      .alexaForBusinessGatewayExecution,
    "arn:aws:iam::aws:policy/AlexaForBusinessLifesizeDelegatedAccessPolicy" =>
      .alexaForBusinessLifesizeDelegatedAccessPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AlexaForBusinessNetworkProfileServicePolicy" =>
      .alexaForBusinessNetworkProfileServicePolicy,
    "arn:aws:iam::aws:policy/AlexaForBusinessPolyDelegatedAccessPolicy" =>
      .alexaForBusinessPolyDelegatedAccessPolicy,
    "arn:aws:iam::aws:policy/AlexaForBusinessReadOnlyAccess" =>
      .alexaForBusinessReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonAPIGatewayAdministrator" =>
      .amazonAPIGatewayAdministrator,
    "arn:aws:iam::aws:policy/AmazonAPIGatewayInvokeFullAccess" =>
      .amazonAPIGatewayInvokeFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonAPIGatewayPushToCloudWatchLogs" =>
      .amazonAPIGatewayPushToCloudWatchLogs,
    "arn:aws:iam::aws:policy/AmazonAppFlowFullAccess" =>
      .amazonAppFlowFullAccess,
    "arn:aws:iam::aws:policy/AmazonAppFlowReadOnlyAccess" =>
      .amazonAppFlowReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonAppStreamFullAccess" =>
      .amazonAppStreamFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonAppStreamPCAAccess" =>
      .amazonAppStreamPCAAccess,
    "arn:aws:iam::aws:policy/AmazonAppStreamReadOnlyAccess" =>
      .amazonAppStreamReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonAppStreamServiceAccess" =>
      .amazonAppStreamServiceAccess,
    "arn:aws:iam::aws:policy/AmazonAthenaFullAccess" => .amazonAthenaFullAccess,
    "arn:aws:iam::aws:policy/AmazonAugmentedAIFullAccess" =>
      .amazonAugmentedAIFullAccess,
    "arn:aws:iam::aws:policy/AmazonAugmentedAIHumanLoopFullAccess" =>
      .amazonAugmentedAIHumanLoopFullAccess,
    "arn:aws:iam::aws:policy/AmazonAugmentedAIIntegratedAPIAccess" =>
      .amazonAugmentedAIIntegratedAPIAccess,
    "arn:aws:iam::aws:policy/AmazonBedrockFullAccess" =>
      .amazonBedrockFullAccess,
    "arn:aws:iam::aws:policy/AmazonBedrockReadOnly" => .amazonBedrockReadOnly,
    "arn:aws:iam::aws:policy/AmazonBraketFullAccess" => .amazonBraketFullAccess,
    "arn:aws:iam::aws:policy/AmazonBraketJobsExecutionPolicy" =>
      .amazonBraketJobsExecutionPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonBraketServiceRolePolicy" =>
      .amazonBraketServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonCloudDirectoryFullAccess" =>
      .amazonCloudDirectoryFullAccess,
    "arn:aws:iam::aws:policy/AmazonCloudDirectoryReadOnlyAccess" =>
      .amazonCloudDirectoryReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonCloudWatchEvidentlyFullAccess" =>
      .amazonCloudWatchEvidentlyFullAccess,
    "arn:aws:iam::aws:policy/AmazonCloudWatchEvidentlyReadOnlyAccess" =>
      .amazonCloudWatchEvidentlyReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCloudWatchEvidentlyServiceRolePolicy" =>
      .amazonCloudWatchEvidentlyServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonCloudWatchRUMFullAccess" =>
      .amazonCloudWatchRUMFullAccess,
    "arn:aws:iam::aws:policy/AmazonCloudWatchRUMReadOnlyAccess" =>
      .amazonCloudWatchRUMReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCloudWatchRUMServiceRolePolicy" =>
      .amazonCloudWatchRUMServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonCodeCatalystFullAccess" =>
      .amazonCodeCatalystFullAccess,
    "arn:aws:iam::aws:policy/AmazonCodeCatalystReadOnlyAccess" =>
      .amazonCodeCatalystReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonCodeCatalystSupportAccess" =>
      .amazonCodeCatalystSupportAccess,
    "arn:aws:iam::aws:policy/AmazonCodeGuruProfilerAgentAccess" =>
      .amazonCodeGuruProfilerAgentAccess,
    "arn:aws:iam::aws:policy/AmazonCodeGuruProfilerFullAccess" =>
      .amazonCodeGuruProfilerFullAccess,
    "arn:aws:iam::aws:policy/AmazonCodeGuruProfilerReadOnlyAccess" =>
      .amazonCodeGuruProfilerReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonCodeGuruReviewerFullAccess" =>
      .amazonCodeGuruReviewerFullAccess,
    "arn:aws:iam::aws:policy/AmazonCodeGuruReviewerReadOnlyAccess" =>
      .amazonCodeGuruReviewerReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCodeGuruReviewerServiceRolePolicy" =>
      .amazonCodeGuruReviewerServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonCodeGuruSecurityFullAccess" =>
      .amazonCodeGuruSecurityFullAccess,
    "arn:aws:iam::aws:policy/AmazonCodeGuruSecurityScanAccess" =>
      .amazonCodeGuruSecurityScanAccess,
    "arn:aws:iam::aws:policy/AmazonCognitoDeveloperAuthenticatedIdentities" =>
      .amazonCognitoDeveloperAuthenticatedIdentities,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCognitoIdpEmailServiceRolePolicy" =>
      .amazonCognitoIdpEmailServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonCognitoIdpServiceRolePolicy" =>
      .amazonCognitoIdpServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonCognitoPowerUser" => .amazonCognitoPowerUser,
    "arn:aws:iam::aws:policy/AmazonCognitoReadOnly" => .amazonCognitoReadOnly,
    "arn:aws:iam::aws:policy/AmazonCognitoUnAuthedIdentitiesSessionPolicy" =>
      .amazonCognitoUnAuthedIdentitiesSessionPolicy,
    "arn:aws:iam::aws:policy/AmazonCognitoUnauthenticatedIdentities" =>
      .amazonCognitoUnauthenticatedIdentities,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonConnectCampaignsServiceLinkedRolePolicy" =>
      .amazonConnectCampaignsServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/AmazonConnectReadOnlyAccess" =>
      .amazonConnectReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonConnectServiceLinkedRolePolicy" =>
      .amazonConnectServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonConnectSynchronizationServiceRolePolicy" =>
      .amazonConnectSynchronizationServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonConnectVoiceIDFullAccess" =>
      .amazonConnectVoiceIDFullAccess,
    "arn:aws:iam::aws:policy/AmazonConnect_FullAccess" =>
      .amazonConnectFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonDMSCloudWatchLogsRole" =>
      .amazonDMSCloudWatchLogsRole,
    "arn:aws:iam::aws:policy/service-role/AmazonDMSRedshiftS3Role" =>
      .amazonDMSRedshiftS3Role,
    "arn:aws:iam::aws:policy/service-role/AmazonDMSVPCManagementRole" =>
      .amazonDMSVPCManagementRole,
    "arn:aws:iam::aws:policy/AmazonDRSVPCManagement" => .amazonDRSVPCManagement,
    "arn:aws:iam::aws:policy/service-role/AmazonDataZoneDomainExecutionRolePolicy" =>
      .amazonDataZoneDomainExecutionRolePolicy,
    "arn:aws:iam::aws:policy/AmazonDataZoneEnvironmentRolePermissionsBoundary" =>
      .amazonDataZoneEnvironmentRolePermissionsBoundary,
    "arn:aws:iam::aws:policy/AmazonDataZoneFullAccess" =>
      .amazonDataZoneFullAccess,
    "arn:aws:iam::aws:policy/AmazonDataZoneFullUserAccess" =>
      .amazonDataZoneFullUserAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonDataZoneGlueManageAccessRolePolicy" =>
      .amazonDataZoneGlueManageAccessRolePolicy,
    "arn:aws:iam::aws:policy/AmazonDataZoneRedshiftGlueProvisioningPolicy" =>
      .amazonDataZoneRedshiftGlueProvisioningPolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonDataZoneRedshiftManageAccessRolePolicy" =>
      .amazonDataZoneRedshiftManageAccessRolePolicy,
    "arn:aws:iam::aws:policy/AmazonDetectiveFullAccess" =>
      .amazonDetectiveFullAccess,
    "arn:aws:iam::aws:policy/AmazonDetectiveInvestigatorAccess" =>
      .amazonDetectiveInvestigatorAccess,
    "arn:aws:iam::aws:policy/AmazonDetectiveMemberAccess" =>
      .amazonDetectiveMemberAccess,
    "arn:aws:iam::aws:policy/AmazonDetectiveOrganizationsAccess" =>
      .amazonDetectiveOrganizationsAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonDetectiveServiceLinkedRolePolicy" =>
      .amazonDetectiveServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/AmazonDevOpsGuruConsoleFullAccess" =>
      .amazonDevOpsGuruConsoleFullAccess,
    "arn:aws:iam::aws:policy/AmazonDevOpsGuruFullAccess" =>
      .amazonDevOpsGuruFullAccess,
    "arn:aws:iam::aws:policy/AmazonDevOpsGuruOrganizationsAccess" =>
      .amazonDevOpsGuruOrganizationsAccess,
    "arn:aws:iam::aws:policy/AmazonDevOpsGuruReadOnlyAccess" =>
      .amazonDevOpsGuruReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonDevOpsGuruServiceRolePolicy" =>
      .amazonDevOpsGuruServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonDocDB-ElasticServiceRolePolicy" =>
      .amazonDocDBElasticServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonDocDBConsoleFullAccess" =>
      .amazonDocDBConsoleFullAccess,
    "arn:aws:iam::aws:policy/AmazonDocDBElasticFullAccess" =>
      .amazonDocDBElasticFullAccess,
    "arn:aws:iam::aws:policy/AmazonDocDBElasticReadOnlyAccess" =>
      .amazonDocDBElasticReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonDocDBFullAccess" => .amazonDocDBFullAccess,
    "arn:aws:iam::aws:policy/AmazonDocDBReadOnlyAccess" =>
      .amazonDocDBReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess" =>
      .amazonDynamoDBFullAccess,
    "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccesswithDataPipeline" =>
      .amazonDynamoDBFullAccesswithDataPipeline,
    "arn:aws:iam::aws:policy/AmazonDynamoDBReadOnlyAccess" =>
      .amazonDynamoDBReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy" =>
      .amazonEBSCSIDriverPolicy,
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess" =>
      .amazonEC2ContainerRegistryFullAccess,
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser" =>
      .amazonEC2ContainerRegistryPowerUser,
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly" =>
      .amazonEC2ContainerRegistryReadOnly,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceAutoscaleRole" =>
      .amazonEC2ContainerServiceAutoscaleRole,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceEventsRole" =>
      .amazonEC2ContainerServiceEventsRole,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceRole" =>
      .amazonEC2ContainerServiceRole,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceforEC2Role" =>
      .amazonEC2ContainerServiceforEC2Role,
    "arn:aws:iam::aws:policy/AmazonEC2FullAccess" => .amazonEC2FullAccess,
    "arn:aws:iam::aws:policy/AmazonEC2ReadOnlyAccess" =>
      .amazonEC2ReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonEC2RolePolicyForLaunchWizard" =>
      .amazonEC2RolePolicyForLaunchWizard,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforAWSCodeDeploy" =>
      .amazonEC2RoleforAWSCodeDeploy,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforAWSCodeDeployLimited" =>
      .amazonEC2RoleforAWSCodeDeployLimited,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforDataPipelineRole" =>
      .amazonEC2RoleforDataPipelineRole,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforSSM" =>
      .amazonEC2RoleforSSM,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2SpotFleetAutoscaleRole" =>
      .amazonEC2SpotFleetAutoscaleRole,
    "arn:aws:iam::aws:policy/service-role/AmazonEC2SpotFleetTaggingRole" =>
      .amazonEC2SpotFleetTaggingRole,
    "arn:aws:iam::aws:policy/AmazonECS_FullAccess" => .amazonECSFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonECSInfrastructureRolePolicyForServiceConnectTransportLayerSecurity" =>
      .amazonECSInfrastructureRolePolicyForServiceConnectTransportLayerSecurity,
    "arn:aws:iam::aws:policy/service-role/AmazonECSInfrastructureRolePolicyForVolumes" =>
      .amazonECSInfrastructureRolePolicyForVolumes,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonECSServiceRolePolicy" =>
      .amazonECSServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy" =>
      .amazonECSTaskExecutionRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonEFSCSIDriverPolicy" =>
      .amazonEFSCSIDriverPolicy,
    "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy" => .amazonEKSClusterPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSConnectorServiceRolePolicy" =>
      .amazonEKSConnectorServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonEKSFargatePodExecutionRolePolicy" =>
      .amazonEKSFargatePodExecutionRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSForFargateServiceRolePolicy" =>
      .amazonEKSForFargateServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonEKSLocalOutpostClusterPolicy" =>
      .amazonEKSLocalOutpostClusterPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSLocalOutpostServiceRolePolicy" =>
      .amazonEKSLocalOutpostServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonEKSServicePolicy" => .amazonEKSServicePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSServiceRolePolicy" =>
      .amazonEKSServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonEKSVPCResourceController" =>
      .amazonEKSVPCResourceController,
    "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy" =>
      .amazonEKSWorkerNodePolicy,
    "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy" => .amazonEKSCNIPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEMRCleanupPolicy" =>
      .amazonEMRCleanupPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEMRContainersServiceRolePolicy" =>
      .amazonEMRContainersServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonEMRFullAccessPolicy_v2" =>
      .amazonEMRFullAccessPolicyV2,
    "arn:aws:iam::aws:policy/AmazonEMRReadOnlyAccessPolicy_v2" =>
      .amazonEMRReadOnlyAccessPolicyV2,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEMRServerlessServiceRolePolicy" =>
      .amazonEMRServerlessServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonEMRServicePolicy_v2" =>
      .amazonEMRServicePolicyV2,
    "arn:aws:iam::aws:policy/AmazonESCognitoAccess" => .amazonESCognitoAccess,
    "arn:aws:iam::aws:policy/AmazonESFullAccess" => .amazonESFullAccess,
    "arn:aws:iam::aws:policy/AmazonESReadOnlyAccess" => .amazonESReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonElastiCacheFullAccess" =>
      .amazonElastiCacheFullAccess,
    "arn:aws:iam::aws:policy/AmazonElastiCacheReadOnlyAccess" =>
      .amazonElastiCacheReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicFullAccess" =>
      .amazonElasticContainerRegistryPublicFullAccess,
    "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicPowerUser" =>
      .amazonElasticContainerRegistryPublicPowerUser,
    "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicReadOnly" =>
      .amazonElasticContainerRegistryPublicReadOnly,
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemClientFullAccess" =>
      .amazonElasticFileSystemClientFullAccess,
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemClientReadOnlyAccess" =>
      .amazonElasticFileSystemClientReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemClientReadWriteAccess" =>
      .amazonElasticFileSystemClientReadWriteAccess,
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemFullAccess" =>
      .amazonElasticFileSystemFullAccess,
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemReadOnlyAccess" =>
      .amazonElasticFileSystemReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonElasticFileSystemServiceRolePolicy" =>
      .amazonElasticFileSystemServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonElasticFileSystemsUtils" =>
      .amazonElasticFileSystemsUtils,
    "arn:aws:iam::aws:policy/service-role/AmazonElasticMapReduceEditorsRole" =>
      .amazonElasticMapReduceEditorsRole,
    "arn:aws:iam::aws:policy/AmazonElasticMapReduceFullAccess" =>
      .amazonElasticMapReduceFullAccess,
    "arn:aws:iam::aws:policy/AmazonElasticMapReducePlacementGroupPolicy" =>
      .amazonElasticMapReducePlacementGroupPolicy,
    "arn:aws:iam::aws:policy/AmazonElasticMapReduceReadOnlyAccess" =>
      .amazonElasticMapReduceReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonElasticMapReduceRole" =>
      .amazonElasticMapReduceRole,
    "arn:aws:iam::aws:policy/service-role/AmazonElasticMapReduceforAutoScalingRole" =>
      .amazonElasticMapReduceforAutoScalingRole,
    "arn:aws:iam::aws:policy/service-role/AmazonElasticMapReduceforEC2Role" =>
      .amazonElasticMapReduceforEC2Role,
    "arn:aws:iam::aws:policy/service-role/AmazonElasticTranscoderRole" =>
      .amazonElasticTranscoderRole,
    "arn:aws:iam::aws:policy/AmazonElasticTranscoder_FullAccess" =>
      .elasticTranscoderFullAccess,
    "arn:aws:iam::aws:policy/AmazonElasticTranscoder_JobsSubmitter" =>
      .elasticTranscoderJobsSubmitter,
    "arn:aws:iam::aws:policy/AmazonElasticTranscoder_ReadOnlyAccess" =>
      .elasticTranscoderReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonElasticsearchServiceRolePolicy" =>
      .amazonElasticsearchServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEventBridgeApiDestinationsServiceRolePolicy" =>
      .amazonEventBridgeApiDestinationsServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess" =>
      .amazonEventBridgeFullAccess,
    "arn:aws:iam::aws:policy/AmazonEventBridgePipesFullAccess" =>
      .amazonEventBridgePipesFullAccess,
    "arn:aws:iam::aws:policy/AmazonEventBridgePipesOperatorAccess" =>
      .amazonEventBridgePipesOperatorAccess,
    "arn:aws:iam::aws:policy/AmazonEventBridgePipesReadOnlyAccess" =>
      .amazonEventBridgePipesReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonEventBridgeReadOnlyAccess" =>
      .amazonEventBridgeReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonEventBridgeSchedulerFullAccess" =>
      .amazonEventBridgeSchedulerFullAccess,
    "arn:aws:iam::aws:policy/AmazonEventBridgeSchedulerReadOnlyAccess" =>
      .amazonEventBridgeSchedulerReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonEventBridgeSchemasFullAccess" =>
      .amazonEventBridgeSchemasFullAccess,
    "arn:aws:iam::aws:policy/AmazonEventBridgeSchemasReadOnlyAccess" =>
      .amazonEventBridgeSchemasReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonEventBridgeSchemasServiceRolePolicy" =>
      .amazonEventBridgeSchemasServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonFISServiceRolePolicy" =>
      .amazonFISServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonFSxConsoleFullAccess" =>
      .amazonFSxConsoleFullAccess,
    "arn:aws:iam::aws:policy/AmazonFSxConsoleReadOnlyAccess" =>
      .amazonFSxConsoleReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonFSxFullAccess" => .amazonFSxFullAccess,
    "arn:aws:iam::aws:policy/AmazonFSxReadOnlyAccess" =>
      .amazonFSxReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonFSxServiceRolePolicy" =>
      .amazonFSxServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonForecastFullAccess" =>
      .amazonForecastFullAccess,
    "arn:aws:iam::aws:policy/AmazonFraudDetectorFullAccessPolicy" =>
      .amazonFraudDetectorFullAccessPolicy,
    "arn:aws:iam::aws:policy/AmazonFreeRTOSFullAccess" =>
      .amazonFreeRTOSFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonFreeRTOSOTAUpdate" =>
      .amazonFreeRTOSOTAUpdate,
    "arn:aws:iam::aws:policy/AmazonGlacierFullAccess" =>
      .amazonGlacierFullAccess,
    "arn:aws:iam::aws:policy/AmazonGlacierReadOnlyAccess" =>
      .amazonGlacierReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonGrafanaAthenaAccess" =>
      .amazonGrafanaAthenaAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonGrafanaCloudWatchAccess" =>
      .amazonGrafanaCloudWatchAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonGrafanaRedshiftAccess" =>
      .amazonGrafanaRedshiftAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonGrafanaServiceLinkedRolePolicy" =>
      .amazonGrafanaServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/AmazonGuardDutyFullAccess" =>
      .amazonGuardDutyFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonGuardDutyMalwareProtectionServiceRolePolicy" =>
      .amazonGuardDutyMalwareProtectionServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonGuardDutyReadOnlyAccess" =>
      .amazonGuardDutyReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonGuardDutyServiceRolePolicy" =>
      .amazonGuardDutyServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonHealthLakeFullAccess" =>
      .amazonHealthLakeFullAccess,
    "arn:aws:iam::aws:policy/AmazonHealthLakeReadOnlyAccess" =>
      .amazonHealthLakeReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonHoneycodeFullAccess" =>
      .amazonHoneycodeFullAccess,
    "arn:aws:iam::aws:policy/AmazonHoneycodeReadOnlyAccess" =>
      .amazonHoneycodeReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonHoneycodeServiceRolePolicy" =>
      .amazonHoneycodeServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonHoneycodeTeamAssociationFullAccess" =>
      .amazonHoneycodeTeamAssociationFullAccess,
    "arn:aws:iam::aws:policy/AmazonHoneycodeTeamAssociationReadOnlyAccess" =>
      .amazonHoneycodeTeamAssociationReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonHoneycodeWorkbookFullAccess" =>
      .amazonHoneycodeWorkbookFullAccess,
    "arn:aws:iam::aws:policy/AmazonHoneycodeWorkbookReadOnlyAccess" =>
      .amazonHoneycodeWorkbookReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonInspector2AgentlessServiceRolePolicy" =>
      .amazonInspector2AgentlessServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonInspector2FullAccess" =>
      .amazonInspector2FullAccess,
    "arn:aws:iam::aws:policy/AmazonInspector2ManagedCisPolicy" =>
      .amazonInspector2ManagedCisPolicy,
    "arn:aws:iam::aws:policy/AmazonInspector2ReadOnlyAccess" =>
      .amazonInspector2ReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonInspector2ServiceRolePolicy" =>
      .amazonInspector2ServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonInspectorFullAccess" =>
      .amazonInspectorFullAccess,
    "arn:aws:iam::aws:policy/AmazonInspectorReadOnlyAccess" =>
      .amazonInspectorReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonInspectorServiceRolePolicy" =>
      .amazonInspectorServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonKendraFullAccess" => .amazonKendraFullAccess,
    "arn:aws:iam::aws:policy/AmazonKendraReadOnlyAccess" =>
      .amazonKendraReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonKeyspacesFullAccess" =>
      .amazonKeyspacesFullAccess,
    "arn:aws:iam::aws:policy/AmazonKeyspacesReadOnlyAccess" =>
      .amazonKeyspacesReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonKeyspacesReadOnlyAccess_v2" =>
      .amazonKeyspacesReadOnlyAccessV2,
    "arn:aws:iam::aws:policy/AmazonKinesisAnalyticsFullAccess" =>
      .amazonKinesisAnalyticsFullAccess,
    "arn:aws:iam::aws:policy/AmazonKinesisAnalyticsReadOnly" =>
      .amazonKinesisAnalyticsReadOnly,
    "arn:aws:iam::aws:policy/AmazonKinesisFirehoseFullAccess" =>
      .amazonKinesisFirehoseFullAccess,
    "arn:aws:iam::aws:policy/AmazonKinesisFirehoseReadOnlyAccess" =>
      .amazonKinesisFirehoseReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonKinesisFullAccess" =>
      .amazonKinesisFullAccess,
    "arn:aws:iam::aws:policy/AmazonKinesisReadOnlyAccess" =>
      .amazonKinesisReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonKinesisVideoStreamsFullAccess" =>
      .amazonKinesisVideoStreamsFullAccess,
    "arn:aws:iam::aws:policy/AmazonKinesisVideoStreamsReadOnlyAccess" =>
      .amazonKinesisVideoStreamsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonLaunchWizardFullAccessV2" =>
      .amazonLaunchWizardFullAccessV2,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonLexChannelsAccess" =>
      .amazonLexChannelsAccess,
    "arn:aws:iam::aws:policy/AmazonLexFullAccess" => .amazonLexFullAccess,
    "arn:aws:iam::aws:policy/AmazonLexReadOnly" => .amazonLexReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonLexReplicationPolicy" =>
      .amazonLexReplicationPolicy,
    "arn:aws:iam::aws:policy/AmazonLexRunBotsOnly" => .amazonLexRunBotsOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonLexV2BotPolicy" =>
      .amazonLexV2BotPolicy,
    "arn:aws:iam::aws:policy/AmazonLookoutEquipmentFullAccess" =>
      .amazonLookoutEquipmentFullAccess,
    "arn:aws:iam::aws:policy/AmazonLookoutEquipmentReadOnlyAccess" =>
      .amazonLookoutEquipmentReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonLookoutMetricsFullAccess" =>
      .amazonLookoutMetricsFullAccess,
    "arn:aws:iam::aws:policy/AmazonLookoutMetricsReadOnlyAccess" =>
      .amazonLookoutMetricsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonLookoutVisionConsoleFullAccess" =>
      .amazonLookoutVisionConsoleFullAccess,
    "arn:aws:iam::aws:policy/AmazonLookoutVisionConsoleReadOnlyAccess" =>
      .amazonLookoutVisionConsoleReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonLookoutVisionFullAccess" =>
      .amazonLookoutVisionFullAccess,
    "arn:aws:iam::aws:policy/AmazonLookoutVisionReadOnlyAccess" =>
      .amazonLookoutVisionReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMCSFullAccess" => .amazonMCSFullAccess,
    "arn:aws:iam::aws:policy/AmazonMCSReadOnlyAccess" =>
      .amazonMCSReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMQApiFullAccess" => .amazonMQApiFullAccess,
    "arn:aws:iam::aws:policy/AmazonMQApiReadOnlyAccess" =>
      .amazonMQApiReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMQFullAccess" => .amazonMQFullAccess,
    "arn:aws:iam::aws:policy/AmazonMQReadOnlyAccess" => .amazonMQReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonMQServiceRolePolicy" =>
      .amazonMQServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonMSKConnectReadOnlyAccess" =>
      .amazonMSKConnectReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMSKFullAccess" => .amazonMSKFullAccess,
    "arn:aws:iam::aws:policy/AmazonMSKReadOnlyAccess" =>
      .amazonMSKReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonMWAAServiceRolePolicy" =>
      .amazonMWAAServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonMachineLearningBatchPredictionsAccess" =>
      .amazonMachineLearningBatchPredictionsAccess,
    "arn:aws:iam::aws:policy/AmazonMachineLearningCreateOnlyAccess" =>
      .amazonMachineLearningCreateOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMachineLearningFullAccess" =>
      .amazonMachineLearningFullAccess,
    "arn:aws:iam::aws:policy/AmazonMachineLearningManageRealTimeEndpointOnlyAccess" =>
      .amazonMachineLearningManageRealTimeEndpointOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMachineLearningReadOnlyAccess" =>
      .amazonMachineLearningReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMachineLearningRealTimePredictionOnlyAccess" =>
      .amazonMachineLearningRealTimePredictionOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonMachineLearningRoleforRedshiftDataSourceV3" =>
      .amazonMachineLearningRoleforRedshiftDataSourceV3,
    "arn:aws:iam::aws:policy/AmazonMacieFullAccess" => .amazonMacieFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonMacieHandshakeRole" =>
      .amazonMacieHandshakeRole,
    "arn:aws:iam::aws:policy/AmazonMacieReadOnlyAccess" =>
      .amazonMacieReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonMacieServiceRole" =>
      .amazonMacieServiceRole,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonMacieServiceRolePolicy" =>
      .amazonMacieServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonManagedBlockchainConsoleFullAccess" =>
      .amazonManagedBlockchainConsoleFullAccess,
    "arn:aws:iam::aws:policy/AmazonManagedBlockchainFullAccess" =>
      .amazonManagedBlockchainFullAccess,
    "arn:aws:iam::aws:policy/AmazonManagedBlockchainReadOnlyAccess" =>
      .amazonManagedBlockchainReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonManagedBlockchainServiceRolePolicy" =>
      .amazonManagedBlockchainServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonMechanicalTurkFullAccess" =>
      .amazonMechanicalTurkFullAccess,
    "arn:aws:iam::aws:policy/AmazonMechanicalTurkReadOnly" =>
      .amazonMechanicalTurkReadOnly,
    "arn:aws:iam::aws:policy/AmazonMemoryDBFullAccess" =>
      .amazonMemoryDBFullAccess,
    "arn:aws:iam::aws:policy/AmazonMemoryDBReadOnlyAccess" =>
      .amazonMemoryDBReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMobileAnalyticsFinancialReportAccess" =>
      .amazonMobileAnalyticsFinancialReportAccess,
    "arn:aws:iam::aws:policy/AmazonMobileAnalyticsFullAccess" =>
      .amazonMobileAnalyticsFullAccess,
    "arn:aws:iam::aws:policy/AmazonMobileAnalyticsNon-financialReportAccess" =>
      .amazonMobileAnalyticsNonfinancialReportAccess,
    "arn:aws:iam::aws:policy/AmazonMobileAnalyticsWriteOnlyAccess" =>
      .amazonMobileAnalyticsWriteOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonMonitronFullAccess" =>
      .amazonMonitronFullAccess,
    "arn:aws:iam::aws:policy/AmazonNimbleStudio-LaunchProfileWorker" =>
      .amazonNimbleStudioLaunchProfileWorker,
    "arn:aws:iam::aws:policy/AmazonNimbleStudio-StudioAdmin" =>
      .amazonNimbleStudioStudioAdmin,
    "arn:aws:iam::aws:policy/AmazonNimbleStudio-StudioUser" =>
      .amazonNimbleStudioStudioUser,
    "arn:aws:iam::aws:policy/AmazonOmicsFullAccess" => .amazonOmicsFullAccess,
    "arn:aws:iam::aws:policy/AmazonOmicsReadOnlyAccess" =>
      .amazonOmicsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonOneEnterpriseFullAccess" =>
      .amazonOneEnterpriseFullAccess,
    "arn:aws:iam::aws:policy/AmazonOneEnterpriseInstallerAccess" =>
      .amazonOneEnterpriseInstallerAccess,
    "arn:aws:iam::aws:policy/AmazonOneEnterpriseReadOnlyAccess" =>
      .amazonOneEnterpriseReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonOpenSearchDashboardsServiceRolePolicy" =>
      .amazonOpenSearchDashboardsServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonOpenSearchIngestionFullAccess" =>
      .amazonOpenSearchIngestionFullAccess,
    "arn:aws:iam::aws:policy/AmazonOpenSearchIngestionReadOnlyAccess" =>
      .amazonOpenSearchIngestionReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonOpenSearchIngestionServiceRolePolicy" =>
      .amazonOpenSearchIngestionServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonOpenSearchServerlessServiceRolePolicy" =>
      .amazonOpenSearchServerlessServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonOpenSearchServiceCognitoAccess" =>
      .amazonOpenSearchServiceCognitoAccess,
    "arn:aws:iam::aws:policy/AmazonOpenSearchServiceFullAccess" =>
      .amazonOpenSearchServiceFullAccess,
    "arn:aws:iam::aws:policy/AmazonOpenSearchServiceReadOnlyAccess" =>
      .amazonOpenSearchServiceReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonOpenSearchServiceRolePolicy" =>
      .amazonOpenSearchServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonPersonalizeFullAccess" =>
      .amazonPersonalizeFullAccess,
    "arn:aws:iam::aws:policy/AmazonPollyFullAccess" => .amazonPollyFullAccess,
    "arn:aws:iam::aws:policy/AmazonPollyReadOnlyAccess" =>
      .amazonPollyReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonPrometheusConsoleFullAccess" =>
      .amazonPrometheusConsoleFullAccess,
    "arn:aws:iam::aws:policy/AmazonPrometheusFullAccess" =>
      .amazonPrometheusFullAccess,
    "arn:aws:iam::aws:policy/AmazonPrometheusQueryAccess" =>
      .amazonPrometheusQueryAccess,
    "arn:aws:iam::aws:policy/AmazonPrometheusRemoteWriteAccess" =>
      .amazonPrometheusRemoteWriteAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonPrometheusScraperServiceRolePolicy" =>
      .amazonPrometheusScraperServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonQFullAccess" => .amazonQFullAccess,
    "arn:aws:iam::aws:policy/AmazonQLDBConsoleFullAccess" =>
      .amazonQLDBConsoleFullAccess,
    "arn:aws:iam::aws:policy/AmazonQLDBFullAccess" => .amazonQLDBFullAccess,
    "arn:aws:iam::aws:policy/AmazonQLDBReadOnly" => .amazonQLDBReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSBetaServiceRolePolicy" =>
      .amazonRDSBetaServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonRDSCustomInstanceProfileRolePolicy" =>
      .amazonRDSCustomInstanceProfileRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSCustomPreviewServiceRolePolicy" =>
      .amazonRDSCustomPreviewServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSCustomServiceRolePolicy" =>
      .amazonRDSCustomServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonRDSDataFullAccess" =>
      .amazonRDSDataFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonRDSDirectoryServiceAccess" =>
      .amazonRDSDirectoryServiceAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole" =>
      .amazonRDSEnhancedMonitoringRole,
    "arn:aws:iam::aws:policy/AmazonRDSFullAccess" => .amazonRDSFullAccess,
    "arn:aws:iam::aws:policy/AmazonRDSPerformanceInsightsFullAccess" =>
      .amazonRDSPerformanceInsightsFullAccess,
    "arn:aws:iam::aws:policy/AmazonRDSPerformanceInsightsReadOnly" =>
      .amazonRDSPerformanceInsightsReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSPreviewServiceRolePolicy" =>
      .amazonRDSPreviewServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonRDSReadOnlyAccess" =>
      .amazonRDSReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSServiceRolePolicy" =>
      .amazonRDSServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonRedshiftAllCommandsFullAccess" =>
      .amazonRedshiftAllCommandsFullAccess,
    "arn:aws:iam::aws:policy/AmazonRedshiftDataFullAccess" =>
      .amazonRedshiftDataFullAccess,
    "arn:aws:iam::aws:policy/AmazonRedshiftFullAccess" =>
      .amazonRedshiftFullAccess,
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditor" =>
      .amazonRedshiftQueryEditor,
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditorV2FullAccess" =>
      .amazonRedshiftQueryEditorV2FullAccess,
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditorV2NoSharing" =>
      .amazonRedshiftQueryEditorV2NoSharing,
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditorV2ReadSharing" =>
      .amazonRedshiftQueryEditorV2ReadSharing,
    "arn:aws:iam::aws:policy/AmazonRedshiftQueryEditorV2ReadWriteSharing" =>
      .amazonRedshiftQueryEditorV2ReadWriteSharing,
    "arn:aws:iam::aws:policy/AmazonRedshiftReadOnlyAccess" =>
      .amazonRedshiftReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonRedshiftServiceLinkedRolePolicy" =>
      .amazonRedshiftServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/AmazonRekognitionCustomLabelsFullAccess" =>
      .amazonRekognitionCustomLabelsFullAccess,
    "arn:aws:iam::aws:policy/AmazonRekognitionFullAccess" =>
      .amazonRekognitionFullAccess,
    "arn:aws:iam::aws:policy/AmazonRekognitionReadOnlyAccess" =>
      .amazonRekognitionReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonRekognitionServiceRole" =>
      .amazonRekognitionServiceRole,
    "arn:aws:iam::aws:policy/AmazonRoute53AutoNamingFullAccess" =>
      .amazonRoute53AutoNamingFullAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53AutoNamingReadOnlyAccess" =>
      .amazonRoute53AutoNamingReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53AutoNamingRegistrantAccess" =>
      .amazonRoute53AutoNamingRegistrantAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53DomainsFullAccess" =>
      .amazonRoute53DomainsFullAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53DomainsReadOnlyAccess" =>
      .amazonRoute53DomainsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53FullAccess" =>
      .amazonRoute53FullAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53ReadOnlyAccess" =>
      .amazonRoute53ReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryClusterFullAccess" =>
      .amazonRoute53RecoveryClusterFullAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryClusterReadOnlyAccess" =>
      .amazonRoute53RecoveryClusterReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryControlConfigFullAccess" =>
      .amazonRoute53RecoveryControlConfigFullAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryControlConfigReadOnlyAccess" =>
      .amazonRoute53RecoveryControlConfigReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryReadinessFullAccess" =>
      .amazonRoute53RecoveryReadinessFullAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53RecoveryReadinessReadOnlyAccess" =>
      .amazonRoute53RecoveryReadinessReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53ResolverFullAccess" =>
      .amazonRoute53ResolverFullAccess,
    "arn:aws:iam::aws:policy/AmazonRoute53ResolverReadOnlyAccess" =>
      .amazonRoute53ResolverReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonS3FullAccess" => .amazonS3FullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonS3ObjectLambdaExecutionRolePolicy" =>
      .amazonS3ObjectLambdaExecutionRolePolicy,
    "arn:aws:iam::aws:policy/AmazonS3OutpostsFullAccess" =>
      .amazonS3OutpostsFullAccess,
    "arn:aws:iam::aws:policy/AmazonS3OutpostsReadOnlyAccess" =>
      .amazonS3OutpostsReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess" => .amazonS3ReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonSESFullAccess" => .amazonSESFullAccess,
    "arn:aws:iam::aws:policy/AmazonSESReadOnlyAccess" =>
      .amazonSESReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonSNSFullAccess" => .amazonSNSFullAccess,
    "arn:aws:iam::aws:policy/AmazonSNSReadOnlyAccess" =>
      .amazonSNSReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonSNSRole" => .amazonSNSRole,
    "arn:aws:iam::aws:policy/AmazonSQSFullAccess" => .amazonSQSFullAccess,
    "arn:aws:iam::aws:policy/AmazonSQSReadOnlyAccess" =>
      .amazonSQSReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonSSMAutomationApproverAccess" =>
      .amazonSSMAutomationApproverAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonSSMAutomationRole" =>
      .amazonSSMAutomationRole,
    "arn:aws:iam::aws:policy/AmazonSSMDirectoryServiceAccess" =>
      .amazonSSMDirectoryServiceAccess,
    "arn:aws:iam::aws:policy/AmazonSSMFullAccess" => .amazonSSMFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonSSMMaintenanceWindowRole" =>
      .amazonSSMMaintenanceWindowRole,
    "arn:aws:iam::aws:policy/AmazonSSMManagedEC2InstanceDefaultPolicy" =>
      .amazonSSMManagedEC2InstanceDefaultPolicy,
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore" =>
      .amazonSSMManagedInstanceCore,
    "arn:aws:iam::aws:policy/AmazonSSMPatchAssociation" =>
      .amazonSSMPatchAssociation,
    "arn:aws:iam::aws:policy/AmazonSSMReadOnlyAccess" =>
      .amazonSSMReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonSSMServiceRolePolicy" =>
      .amazonSSMServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonSageMakerAdmin-ServiceCatalogProductsServiceRolePolicy" =>
      .amazonSageMakerAdminServiceCatalogProductsServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonSageMakerCanvasAIServicesAccess" =>
      .amazonSageMakerCanvasAIServicesAccess,
    "arn:aws:iam::aws:policy/AmazonSageMakerCanvasBedrockAccess" =>
      .amazonSageMakerCanvasBedrockAccess,
    "arn:aws:iam::aws:policy/AmazonSageMakerCanvasDataPrepFullAccess" =>
      .amazonSageMakerCanvasDataPrepFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerCanvasDirectDeployAccess" =>
      .amazonSageMakerCanvasDirectDeployAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerCanvasForecastAccess" =>
      .amazonSageMakerCanvasForecastAccess,
    "arn:aws:iam::aws:policy/AmazonSageMakerCanvasFullAccess" =>
      .amazonSageMakerCanvasFullAccess,
    "arn:aws:iam::aws:policy/AmazonSageMakerClusterInstanceRolePolicy" =>
      .amazonSageMakerClusterInstanceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonSageMakerCoreServiceRolePolicy" =>
      .amazonSageMakerCoreServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerEdgeDeviceFleetPolicy" =>
      .amazonSageMakerEdgeDeviceFleetPolicy,
    "arn:aws:iam::aws:policy/AmazonSageMakerFeatureStoreAccess" =>
      .amazonSageMakerFeatureStoreAccess,
    "arn:aws:iam::aws:policy/AmazonSageMakerFullAccess" =>
      .amazonSageMakerFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerGeospatialExecutionRole" =>
      .amazonSageMakerGeospatialExecutionRole,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerGeospatialFullAccess" =>
      .amazonSageMakerGeospatialFullAccess,
    "arn:aws:iam::aws:policy/AmazonSageMakerGroundTruthExecution" =>
      .amazonSageMakerGroundTruthExecution,
    "arn:aws:iam::aws:policy/AmazonSageMakerMechanicalTurkAccess" =>
      .amazonSageMakerMechanicalTurkAccess,
    "arn:aws:iam::aws:policy/AmazonSageMakerModelGovernanceUseAccess" =>
      .amazonSageMakerModelGovernanceUseAccess,
    "arn:aws:iam::aws:policy/AmazonSageMakerModelRegistryFullAccess" =>
      .amazonSageMakerModelRegistryFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonSageMakerNotebooksServiceRolePolicy" =>
      .amazonSageMakerNotebooksServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerPartnerServiceCatalogProductsApiGatewayServiceRolePolicy" =>
      .amazonSageMakerPartnerServiceCatalogProductsApiGatewayServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerPartnerServiceCatalogProductsCloudFormationServiceRolePolicy" =>
      .amazonSageMakerPartnerServiceCatalogProductsCloudFormationServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerPartnerServiceCatalogProductsLambdaServiceRolePolicy" =>
      .amazonSageMakerPartnerServiceCatalogProductsLambdaServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonSageMakerPipelinesIntegrations" =>
      .amazonSageMakerPipelinesIntegrations,
    "arn:aws:iam::aws:policy/AmazonSageMakerReadOnly" =>
      .amazonSageMakerReadOnly,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsApiGatewayServiceRolePolicy" =>
      .amazonSageMakerServiceCatalogProductsApiGatewayServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsCloudformationServiceRolePolicy" =>
      .amazonSageMakerServiceCatalogProductsCloudformationServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonSageMakerServiceCatalogProductsCodeBuildServiceRolePolicy" =>
      .amazonSageMakerServiceCatalogProductsCodeBuildServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsCodePipelineServiceRolePolicy" =>
      .amazonSageMakerServiceCatalogProductsCodePipelineServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsEventsServiceRolePolicy" =>
      .amazonSageMakerServiceCatalogProductsEventsServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsFirehoseServiceRolePolicy" =>
      .amazonSageMakerServiceCatalogProductsFirehoseServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsGlueServiceRolePolicy" =>
      .amazonSageMakerServiceCatalogProductsGlueServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/AmazonSageMakerServiceCatalogProductsLambdaServiceRolePolicy" =>
      .amazonSageMakerServiceCatalogProductsLambdaServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonSecurityLakeAdministrator" =>
      .amazonSecurityLakeAdministrator,
    "arn:aws:iam::aws:policy/service-role/AmazonSecurityLakeMetastoreManager" =>
      .amazonSecurityLakeMetastoreManager,
    "arn:aws:iam::aws:policy/AmazonSecurityLakePermissionsBoundary" =>
      .amazonSecurityLakePermissionsBoundary,
    "arn:aws:iam::aws:policy/AmazonTextractFullAccess" =>
      .amazonTextractFullAccess,
    "arn:aws:iam::aws:policy/service-role/AmazonTextractServiceRole" =>
      .amazonTextractServiceRole,
    "arn:aws:iam::aws:policy/AmazonTimestreamConsoleFullAccess" =>
      .amazonTimestreamConsoleFullAccess,
    "arn:aws:iam::aws:policy/AmazonTimestreamFullAccess" =>
      .amazonTimestreamFullAccess,
    "arn:aws:iam::aws:policy/AmazonTimestreamInfluxDBFullAccess" =>
      .amazonTimestreamInfluxDBFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonTimestreamInfluxDBServiceRolePolicy" =>
      .amazonTimestreamInfluxDBServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonTimestreamReadOnlyAccess" =>
      .amazonTimestreamReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonTranscribeFullAccess" =>
      .amazonTranscribeFullAccess,
    "arn:aws:iam::aws:policy/AmazonTranscribeReadOnlyAccess" =>
      .amazonTranscribeReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonVPCCrossAccountNetworkInterfaceOperations" =>
      .amazonVPCCrossAccountNetworkInterfaceOperations,
    "arn:aws:iam::aws:policy/AmazonVPCFullAccess" => .amazonVPCFullAccess,
    "arn:aws:iam::aws:policy/AmazonVPCNetworkAccessAnalyzerFullAccessPolicy" =>
      .amazonVPCNetworkAccessAnalyzerFullAccessPolicy,
    "arn:aws:iam::aws:policy/AmazonVPCReachabilityAnalyzerFullAccessPolicy" =>
      .amazonVPCReachabilityAnalyzerFullAccessPolicy,
    "arn:aws:iam::aws:policy/AmazonVPCReachabilityAnalyzerPathComponentReadPolicy" =>
      .amazonVPCReachabilityAnalyzerPathComponentReadPolicy,
    "arn:aws:iam::aws:policy/AmazonVPCReadOnlyAccess" =>
      .amazonVPCReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonWorkDocsFullAccess" =>
      .amazonWorkDocsFullAccess,
    "arn:aws:iam::aws:policy/AmazonWorkDocsReadOnlyAccess" =>
      .amazonWorkDocsReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonWorkMailEventsServiceRolePolicy" =>
      .amazonWorkMailEventsServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonWorkMailFullAccess" =>
      .amazonWorkMailFullAccess,
    "arn:aws:iam::aws:policy/AmazonWorkMailMessageFlowFullAccess" =>
      .amazonWorkMailMessageFlowFullAccess,
    "arn:aws:iam::aws:policy/AmazonWorkMailMessageFlowReadOnlyAccess" =>
      .amazonWorkMailMessageFlowReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonWorkMailReadOnlyAccess" =>
      .amazonWorkMailReadOnlyAccess,
    "arn:aws:iam::aws:policy/AmazonWorkSpacesAdmin" => .amazonWorkSpacesAdmin,
    "arn:aws:iam::aws:policy/AmazonWorkSpacesApplicationManagerAdminAccess" =>
      .amazonWorkSpacesApplicationManagerAdminAccess,
    "arn:aws:iam::aws:policy/AmazonWorkSpacesSelfServiceAccess" =>
      .amazonWorkSpacesSelfServiceAccess,
    "arn:aws:iam::aws:policy/AmazonWorkSpacesServiceAccess" =>
      .amazonWorkSpacesServiceAccess,
    "arn:aws:iam::aws:policy/AmazonWorkSpacesWebReadOnly" =>
      .amazonWorkSpacesWebReadOnly,
    "arn:aws:iam::aws:policy/aws-service-role/AmazonWorkSpacesWebServiceRolePolicy" =>
      .amazonWorkSpacesWebServiceRolePolicy,
    "arn:aws:iam::aws:policy/AmazonWorkspacesPCAAccess" =>
      .amazonWorkspacesPCAAccess,
    "arn:aws:iam::aws:policy/AmazonZocaloFullAccess" => .amazonZocaloFullAccess,
    "arn:aws:iam::aws:policy/AmazonZocaloReadOnlyAccess" =>
      .amazonZocaloReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/AmplifyBackendDeployFullAccess" =>
      .amplifyBackendDeployFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AppIntegrationsServiceLinkedRolePolicy" =>
      .appIntegrationsServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AppRunnerNetworkingServiceRolePolicy" =>
      .appRunnerNetworkingServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/AppRunnerServiceRolePolicy" =>
      .appRunnerServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/ApplicationAutoScalingForAmazonAppStreamAccess" =>
      .applicationAutoScalingForAmazonAppStreamAccess,
    "arn:aws:iam::aws:policy/aws-service-role/ApplicationDiscoveryServiceContinuousExportServiceRolePolicy" =>
      .applicationDiscoveryServiceContinuousExportServiceRolePolicy,
    "arn:aws:iam::aws:policy/AutoScalingConsoleFullAccess" =>
      .autoScalingConsoleFullAccess,
    "arn:aws:iam::aws:policy/AutoScalingConsoleReadOnlyAccess" =>
      .autoScalingConsoleReadOnlyAccess,
    "arn:aws:iam::aws:policy/AutoScalingFullAccess" => .autoScalingFullAccess,
    "arn:aws:iam::aws:policy/service-role/AutoScalingNotificationAccessRole" =>
      .autoScalingNotificationAccessRole,
    "arn:aws:iam::aws:policy/AutoScalingReadOnlyAccess" =>
      .autoScalingReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/AutoScalingServiceRolePolicy" =>
      .autoScalingServiceRolePolicy,
    "arn:aws:iam::aws:policy/AwsGlueDataBrewFullAccessPolicy" =>
      .awsGlueDataBrewFullAccessPolicy,
    "arn:aws:iam::aws:policy/AwsGlueSessionUserRestrictedNotebookPolicy" =>
      .awsGlueSessionUserRestrictedNotebookPolicy,
    "arn:aws:iam::aws:policy/service-role/AwsGlueSessionUserRestrictedNotebookServiceRole" =>
      .awsGlueSessionUserRestrictedNotebookServiceRole,
    "arn:aws:iam::aws:policy/AwsGlueSessionUserRestrictedPolicy" =>
      .awsGlueSessionUserRestrictedPolicy,
    "arn:aws:iam::aws:policy/service-role/AwsGlueSessionUserRestrictedServiceRole" =>
      .awsGlueSessionUserRestrictedServiceRole,
    "arn:aws:iam::aws:policy/aws-service-role/BatchServiceRolePolicy" =>
      .batchServiceRolePolicy,
    "arn:aws:iam::aws:policy/job-function/Billing" => .billing,
    "arn:aws:iam::aws:policy/aws-service-role/CertificateManagerServiceRolePolicy" =>
      .certificateManagerServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/ClientVPNServiceConnectionsRolePolicy" =>
      .clientVPNServiceConnectionsRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/ClientVPNServiceRolePolicy" =>
      .clientVPNServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/CloudFormationStackSetsOrgAdminServiceRolePolicy" =>
      .cloudFormationStackSetsOrgAdminServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/CloudFormationStackSetsOrgMemberServiceRolePolicy" =>
      .cloudFormationStackSetsOrgMemberServiceRolePolicy,
    "arn:aws:iam::aws:policy/CloudFrontFullAccess" => .cloudFrontFullAccess,
    "arn:aws:iam::aws:policy/CloudFrontReadOnlyAccess" =>
      .cloudFrontReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/CloudHSMServiceRolePolicy" =>
      .cloudHSMServiceRolePolicy,
    "arn:aws:iam::aws:policy/CloudSearchFullAccess" => .cloudSearchFullAccess,
    "arn:aws:iam::aws:policy/CloudSearchReadOnlyAccess" =>
      .cloudSearchReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/CloudTrailServiceRolePolicy" =>
      .cloudTrailServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatch-CrossAccountAccess" =>
      .cloudWatchCrossAccountAccess,
    "arn:aws:iam::aws:policy/CloudWatchActionsEC2Access" =>
      .cloudWatchActionsEC2Access,
    "arn:aws:iam::aws:policy/CloudWatchAgentAdminPolicy" =>
      .cloudWatchAgentAdminPolicy,
    "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy" =>
      .cloudWatchAgentServerPolicy,
    "arn:aws:iam::aws:policy/CloudWatchApplicationInsightsFullAccess" =>
      .cloudWatchApplicationInsightsFullAccess,
    "arn:aws:iam::aws:policy/CloudWatchApplicationInsightsReadOnlyAccess" =>
      .cloudWatchApplicationInsightsReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatchApplicationSignalsServiceRolePolicy" =>
      .cloudWatchApplicationSignalsServiceRolePolicy,
    "arn:aws:iam::aws:policy/CloudWatchAutomaticDashboardsAccess" =>
      .cloudWatchAutomaticDashboardsAccess,
    "arn:aws:iam::aws:policy/CloudWatchCrossAccountSharingConfiguration" =>
      .cloudWatchCrossAccountSharingConfiguration,
    "arn:aws:iam::aws:policy/service-role/CloudWatchEventsBuiltInTargetExecutionAccess" =>
      .cloudWatchEventsBuiltInTargetExecutionAccess,
    "arn:aws:iam::aws:policy/CloudWatchEventsFullAccess" =>
      .cloudWatchEventsFullAccess,
    "arn:aws:iam::aws:policy/service-role/CloudWatchEventsInvocationAccess" =>
      .cloudWatchEventsInvocationAccess,
    "arn:aws:iam::aws:policy/CloudWatchEventsReadOnlyAccess" =>
      .cloudWatchEventsReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatchEventsServiceRolePolicy" =>
      .cloudWatchEventsServiceRolePolicy,
    "arn:aws:iam::aws:policy/CloudWatchFullAccess" => .cloudWatchFullAccess,
    "arn:aws:iam::aws:policy/CloudWatchFullAccessV2" => .cloudWatchFullAccessV2,
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatchInternetMonitorServiceRolePolicy" =>
      .cloudWatchInternetMonitorServiceRolePolicy,
    "arn:aws:iam::aws:policy/CloudWatchLambdaInsightsExecutionRolePolicy" =>
      .cloudWatchLambdaInsightsExecutionRolePolicy,
    "arn:aws:iam::aws:policy/CloudWatchLogsCrossAccountSharingConfiguration" =>
      .cloudWatchLogsCrossAccountSharingConfiguration,
    "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess" =>
      .cloudWatchLogsFullAccess,
    "arn:aws:iam::aws:policy/CloudWatchLogsReadOnlyAccess" =>
      .cloudWatchLogsReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/CloudWatchNetworkMonitorServiceRolePolicy" =>
      .cloudWatchNetworkMonitorServiceRolePolicy,
    "arn:aws:iam::aws:policy/CloudWatchReadOnlyAccess" =>
      .cloudWatchReadOnlyAccess,
    "arn:aws:iam::aws:policy/CloudWatchSyntheticsFullAccess" =>
      .cloudWatchSyntheticsFullAccess,
    "arn:aws:iam::aws:policy/CloudWatchSyntheticsReadOnlyAccess" =>
      .cloudWatchSyntheticsReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/CloudwatchApplicationInsightsServiceLinkedRolePolicy" =>
      .cloudwatchApplicationInsightsServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/service-role/ComprehendDataAccessRolePolicy" =>
      .comprehendDataAccessRolePolicy,
    "arn:aws:iam::aws:policy/ComprehendFullAccess" => .comprehendFullAccess,
    "arn:aws:iam::aws:policy/ComprehendMedicalFullAccess" =>
      .comprehendMedicalFullAccess,
    "arn:aws:iam::aws:policy/ComprehendReadOnly" => .comprehendReadOnly,
    "arn:aws:iam::aws:policy/ComputeOptimizerReadOnlyAccess" =>
      .computeOptimizerReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/ComputeOptimizerServiceRolePolicy" =>
      .computeOptimizerServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/ConfigConformsServiceRolePolicy" =>
      .configConformsServiceRolePolicy,
    "arn:aws:iam::aws:policy/CostOptimizationHubAdminAccess" =>
      .costOptimizationHubAdminAccess,
    "arn:aws:iam::aws:policy/CostOptimizationHubReadOnlyAccess" =>
      .costOptimizationHubReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/CostOptimizationHubServiceRolePolicy" =>
      .costOptimizationHubServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/CustomerProfilesServiceLinkedRolePolicy" =>
      .customerProfilesServiceLinkedRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/DAXServiceRolePolicy" =>
      .dAXServiceRolePolicy,
    "arn:aws:iam::aws:policy/job-function/DataScientist" => .dataScientist,
    "arn:aws:iam::aws:policy/job-function/DatabaseAdministrator" =>
      .databaseAdministrator,
    "arn:aws:iam::aws:policy/aws-service-role/DynamoDBCloudWatchContributorInsightsServiceRolePolicy" =>
      .dynamoDBCloudWatchContributorInsightsServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/DynamoDBKinesisReplicationServiceRolePolicy" =>
      .dynamoDBKinesisReplicationServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/DynamoDBReplicationServiceRolePolicy" =>
      .dynamoDBReplicationServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/EC2FastLaunchServiceRolePolicy" =>
      .eC2FastLaunchServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/EC2FleetTimeShiftableServiceRolePolicy" =>
      .eC2FleetTimeShiftableServiceRolePolicy,
    "arn:aws:iam::aws:policy/service-role/EC2ImageBuilderLifecycleExecutionPolicy" =>
      .eC2ImageBuilderLifecycleExecutionPolicy,
    "arn:aws:iam::aws:policy/EC2InstanceConnect" => .eC2InstanceConnect,
    "arn:aws:iam::aws:policy/EC2InstanceProfileForImageBuilder" =>
      .eC2InstanceProfileForImageBuilder,
    "arn:aws:iam::aws:policy/EC2InstanceProfileForImageBuilderECRContainerBuilds" =>
      .eC2InstanceProfileForImageBuilderECRContainerBuilds,
    "arn:aws:iam::aws:policy/aws-service-role/ECRReplicationServiceRolePolicy" =>
      .eCRReplicationServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/EMRDescribeClusterPolicyForEMRWAL" =>
      .eMRDescribeClusterPolicyForEMRWAL,
    "arn:aws:iam::aws:policy/Ec2ImageBuilderCrossAccountDistributionAccess" =>
      .ec2ImageBuilderCrossAccountDistributionAccess,
    "arn:aws:iam::aws:policy/aws-service-role/Ec2InstanceConnectEndpoint" =>
      .ec2InstanceConnectEndpoint,
    "arn:aws:iam::aws:policy/aws-service-role/ElastiCacheServiceRolePolicy" =>
      .elastiCacheServiceRolePolicy,
    "arn:aws:iam::aws:policy/ElasticLoadBalancingFullAccess" =>
      .elasticLoadBalancingFullAccess,
    "arn:aws:iam::aws:policy/ElasticLoadBalancingReadOnly" =>
      .elasticLoadBalancingReadOnly,
    "arn:aws:iam::aws:policy/ElementalActivationsDownloadSoftwareAccess" =>
      .elementalActivationsDownloadSoftwareAccess,
    "arn:aws:iam::aws:policy/ElementalActivationsFullAccess" =>
      .elementalActivationsFullAccess,
    "arn:aws:iam::aws:policy/ElementalActivationsGenerateLicenses" =>
      .elementalActivationsGenerateLicenses,
    "arn:aws:iam::aws:policy/ElementalActivationsReadOnlyAccess" =>
      .elementalActivationsReadOnlyAccess,
    "arn:aws:iam::aws:policy/ElementalAppliancesSoftwareFullAccess" =>
      .elementalAppliancesSoftwareFullAccess,
    "arn:aws:iam::aws:policy/ElementalAppliancesSoftwareReadOnlyAccess" =>
      .elementalAppliancesSoftwareReadOnlyAccess,
    "arn:aws:iam::aws:policy/ElementalSupportCenterFullAccess" =>
      .elementalSupportCenterFullAccess,
    "arn:aws:iam::aws:policy/aws-service-role/FMSServiceRolePolicy" =>
      .fMSServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/FSxDeleteServiceLinkedRoleAccess" =>
      .fSxDeleteServiceLinkedRoleAccess,
    "arn:aws:iam::aws:policy/GlobalAcceleratorFullAccess" =>
      .globalAcceleratorFullAccess,
    "arn:aws:iam::aws:policy/GlobalAcceleratorReadOnlyAccess" =>
      .globalAcceleratorReadOnlyAccess,
    "arn:aws:iam::aws:policy/service-role/GreengrassOTAUpdateArtifactAccess" =>
      .greengrassOTAUpdateArtifactAccess,
    "arn:aws:iam::aws:policy/GroundTruthSyntheticConsoleFullAccess" =>
      .groundTruthSyntheticConsoleFullAccess,
    "arn:aws:iam::aws:policy/GroundTruthSyntheticConsoleReadOnlyAccess" =>
      .groundTruthSyntheticConsoleReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/Health_OrganizationsServiceRolePolicy" =>
      .healthOrganizationsServiceRolePolicy,
    "arn:aws:iam::aws:policy/IAMAccessAdvisorReadOnly" =>
      .iAMAccessAdvisorReadOnly,
    "arn:aws:iam::aws:policy/IAMAccessAnalyzerFullAccess" =>
      .iAMAccessAnalyzerFullAccess,
    "arn:aws:iam::aws:policy/IAMAccessAnalyzerReadOnlyAccess" =>
      .iAMAccessAnalyzerReadOnlyAccess,
    "arn:aws:iam::aws:policy/IAMFullAccess" => .iAMFullAccess,
    "arn:aws:iam::aws:policy/IAMReadOnlyAccess" => .iAMReadOnlyAccess,
    "arn:aws:iam::aws:policy/IAMSelfManageServiceSpecificCredentials" =>
      .iAMSelfManageServiceSpecificCredentials,
    "arn:aws:iam::aws:policy/IAMUserChangePassword" => .iAMUserChangePassword,
    "arn:aws:iam::aws:policy/IAMUserSSHKeys" => .iAMUserSSHKeys,
    "arn:aws:iam::aws:policy/IVSFullAccess" => .iVSFullAccess,
    "arn:aws:iam::aws:policy/IVSReadOnlyAccess" => .iVSReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/IVSRecordToS3" => .iVSRecordToS3,
    "arn:aws:iam::aws:policy/aws-service-role/KafkaConnectServiceRolePolicy" =>
      .kafkaConnectServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/KafkaServiceRolePolicy" =>
      .kafkaServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/KeyspacesReplicationServiceRolePolicy" =>
      .keyspacesReplicationServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/LakeFormationDataAccessServiceRolePolicy" =>
      .lakeFormationDataAccessServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/LexBotPolicy" => .lexBotPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/LexChannelPolicy" =>
      .lexChannelPolicy,
    "arn:aws:iam::aws:policy/aws-service-role/LightsailExportAccess" =>
      .lightsailExportAccess,
    "arn:aws:iam::aws:policy/MediaConnectGatewayInstanceRolePolicy" =>
      .mediaConnectGatewayInstanceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/MediaPackageServiceRolePolicy" =>
      .mediaPackageServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/MemoryDBServiceRolePolicy" =>
      .memoryDBServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/MigrationHubDMSAccessServiceRolePolicy" =>
      .migrationHubDMSAccessServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/MigrationHubSMSAccessServiceRolePolicy" =>
      .migrationHubSMSAccessServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/MigrationHubServiceRolePolicy" =>
      .migrationHubServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/MonitronServiceRolePolicy" =>
      .monitronServiceRolePolicy,
    "arn:aws:iam::aws:policy/NeptuneConsoleFullAccess" =>
      .neptuneConsoleFullAccess,
    "arn:aws:iam::aws:policy/NeptuneFullAccess" => .neptuneFullAccess,
    "arn:aws:iam::aws:policy/NeptuneGraphReadOnlyAccess" =>
      .neptuneGraphReadOnlyAccess,
    "arn:aws:iam::aws:policy/NeptuneReadOnlyAccess" => .neptuneReadOnlyAccess,
    "arn:aws:iam::aws:policy/job-function/NetworkAdministrator" =>
      .networkAdministrator,
    "arn:aws:iam::aws:policy/OAMFullAccess" => .oAMFullAccess,
    "arn:aws:iam::aws:policy/OAMReadOnlyAccess" => .oAMReadOnlyAccess,
    "arn:aws:iam::aws:policy/PartnerCentralAccountManagementUserRoleAssociation" =>
      .partnerCentralAccountManagementUserRoleAssociation,
    "arn:aws:iam::aws:policy/PowerUserAccess" => .powerUserAccess,
    "arn:aws:iam::aws:policy/service-role/QuickSightAccessForS3StorageManagementAnalyticsReadOnly" =>
      .quickSightAccessForS3StorageManagementAnalyticsReadOnly,
    "arn:aws:iam::aws:policy/service-role/RDSCloudHsmAuthorizationRole" =>
      .rDSCloudHsmAuthorizationRole,
    "arn:aws:iam::aws:policy/service-role/ROSAAmazonEBSCSIDriverOperatorPolicy" =>
      .rOSAAmazonEBSCSIDriverOperatorPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSACloudNetworkConfigOperatorPolicy" =>
      .rOSACloudNetworkConfigOperatorPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSAControlPlaneOperatorPolicy" =>
      .rOSAControlPlaneOperatorPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSAImageRegistryOperatorPolicy" =>
      .rOSAImageRegistryOperatorPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSAIngressOperatorPolicy" =>
      .rOSAIngressOperatorPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSAInstallerPolicy" =>
      .rOSAInstallerPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSAKMSProviderPolicy" =>
      .rOSAKMSProviderPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSAKubeControllerPolicy" =>
      .rOSAKubeControllerPolicy,
    "arn:aws:iam::aws:policy/ROSAManageSubscription" => .rOSAManageSubscription,
    "arn:aws:iam::aws:policy/service-role/ROSANodePoolManagementPolicy" =>
      .rOSANodePoolManagementPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSASRESupportPolicy" =>
      .rOSASRESupportPolicy,
    "arn:aws:iam::aws:policy/service-role/ROSAWorkerInstancePolicy" =>
      .rOSAWorkerInstancePolicy,
    "arn:aws:iam::aws:policy/ReadOnlyAccess" => .readOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/ResourceGroupsServiceRolePolicy" =>
      .resourceGroupsServiceRolePolicy,
    "arn:aws:iam::aws:policy/ResourceGroupsandTagEditorFullAccess" =>
      .resourceGroupsandTagEditorFullAccess,
    "arn:aws:iam::aws:policy/ResourceGroupsandTagEditorReadOnlyAccess" =>
      .resourceGroupsandTagEditorReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/Route53RecoveryReadinessServiceRolePolicy" =>
      .route53RecoveryReadinessServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/Route53ResolverServiceRolePolicy" =>
      .route53ResolverServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/S3StorageLensServiceRolePolicy" =>
      .s3StorageLensServiceRolePolicy,
    "arn:aws:iam::aws:policy/SecretsManagerReadWrite" =>
      .secretsManagerReadWrite,
    "arn:aws:iam::aws:policy/SecurityAudit" => .securityAudit,
    "arn:aws:iam::aws:policy/aws-service-role/SecurityLakeServiceLinkedRole" =>
      .securityLakeServiceLinkedRole,
    "arn:aws:iam::aws:policy/ServerMigrationConnector" =>
      .serverMigrationConnector,
    "arn:aws:iam::aws:policy/ServerMigrationServiceConsoleFullAccess" =>
      .serverMigrationServiceConsoleFullAccess,
    "arn:aws:iam::aws:policy/service-role/ServerMigrationServiceLaunchRole" =>
      .serverMigrationServiceLaunchRole,
    "arn:aws:iam::aws:policy/service-role/ServerMigrationServiceRoleForInstanceValidation" =>
      .serverMigrationServiceRoleForInstanceValidation,
    "arn:aws:iam::aws:policy/service-role/ServerMigration_ServiceRole" =>
      .aWSServerMigrationServiceRole,
    "arn:aws:iam::aws:policy/ServiceQuotasFullAccess" =>
      .serviceQuotasFullAccess,
    "arn:aws:iam::aws:policy/ServiceQuotasReadOnlyAccess" =>
      .serviceQuotasReadOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/ServiceQuotasServiceRolePolicy" =>
      .serviceQuotasServiceRolePolicy,
    "arn:aws:iam::aws:policy/SimpleWorkflowFullAccess" =>
      .simpleWorkflowFullAccess,
    "arn:aws:iam::aws:policy/job-function/SupportUser" => .supportUser,
    "arn:aws:iam::aws:policy/job-function/SystemAdministrator" =>
      .systemAdministrator,
    "arn:aws:iam::aws:policy/TranslateFullAccess" => .translateFullAccess,
    "arn:aws:iam::aws:policy/TranslateReadOnly" => .translateReadOnly,
    "arn:aws:iam::aws:policy/service-role/VMImportExportRoleForAWSConnector" =>
      .vMImportExportRoleForAWSConnector,
    "arn:aws:iam::aws:policy/VPCLatticeFullAccess" => .vPCLatticeFullAccess,
    "arn:aws:iam::aws:policy/VPCLatticeReadOnlyAccess" =>
      .vPCLatticeReadOnlyAccess,
    "arn:aws:iam::aws:policy/VPCLatticeServicesInvokeAccess" =>
      .vPCLatticeServicesInvokeAccess,
    "arn:aws:iam::aws:policy/job-function/ViewOnlyAccess" => .viewOnlyAccess,
    "arn:aws:iam::aws:policy/aws-service-role/WAFLoggingServiceRolePolicy" =>
      .wAFLoggingServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/WAFRegionalLoggingServiceRolePolicy" =>
      .wAFRegionalLoggingServiceRolePolicy,
    "arn:aws:iam::aws:policy/aws-service-role/WAFV2LoggingServiceRolePolicy" =>
      .wAFV2LoggingServiceRolePolicy,
    "arn:aws:iam::aws:policy/WellArchitectedConsoleFullAccess" =>
      .wellArchitectedConsoleFullAccess,
    "arn:aws:iam::aws:policy/WellArchitectedConsoleReadOnlyAccess" =>
      .wellArchitectedConsoleReadOnlyAccess,
    _ => throw ArgumentError('Unknown ManagedPolicy value: $value'),
  };
}
