// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_pulumiservice/api.dart' as module_api;
import 'package:pulumi_pulumiservice/index.dart' as module_index;
import 'package:pulumi_pulumiservice/providers.dart' as module_providers;

final api = _ApiModuleNamespace();
final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _ApiModuleNamespace {
  _ApiModuleNamespace();
  final Account = module_api.Account.new;
  final AccountArgs = module_api.AccountArgs.new;
  final AgentAutomationV2 = module_api.AgentAutomationV2.new;
  final AgentAutomationV2Args = module_api.AgentAutomationV2Args.new;
  final AuditLogExportConfiguration =
      module_api.AuditLogExportConfiguration.new;
  final AuditLogExportConfigurationArgs =
      module_api.AuditLogExportConfigurationArgs.new;
  final AzureDevOpsIntegration = module_api.AzureDevOpsIntegration.new;
  final AzureDevOpsIntegrationArgs = module_api.AzureDevOpsIntegrationArgs.new;
  final BitBucketIntegration = module_api.BitBucketIntegration.new;
  final BitBucketIntegrationArgs = module_api.BitBucketIntegrationArgs.new;
  final Config = module_api.Config.new;
  final ConfigArgs = module_api.ConfigArgs.new;
  final CustomVCSIntegration = module_api.CustomVCSIntegration.new;
  final CustomVCSIntegrationArgs = module_api.CustomVCSIntegrationArgs.new;
  final CustomVCSRepository = module_api.CustomVCSRepository.new;
  final CustomVCSRepositoryArgs = module_api.CustomVCSRepositoryArgs.new;
  final DefaultOrganization = module_api.DefaultOrganization.new;
  final DefaultOrganizationArgs = module_api.DefaultOrganizationArgs.new;
  final Definition = module_api.Definition.new;
  final DefinitionArgs = module_api.DefinitionArgs.new;
  final Environment = module_api.Environment.new;
  final EnvironmentArgs = module_api.EnvironmentArgs.new;
  final EnvironmentDraft = module_api.EnvironmentDraft.new;
  final EnvironmentDraftArgs = module_api.EnvironmentDraftArgs.new;
  final EnvironmentSchedule = module_api.EnvironmentSchedule.new;
  final EnvironmentScheduleArgs = module_api.EnvironmentScheduleArgs.new;
  final EnvironmentSettings = module_api.EnvironmentSettings.new;
  final EnvironmentSettingsArgs = module_api.EnvironmentSettingsArgs.new;
  final EnvironmentTag = module_api.EnvironmentTag.new;
  final EnvironmentTagArgs = module_api.EnvironmentTagArgs.new;
  final Gate = module_api.Gate.new;
  final GateArgs = module_api.GateArgs.new;
  final GitHubEnterpriseIntegration =
      module_api.GitHubEnterpriseIntegration.new;
  final GitHubEnterpriseIntegrationArgs =
      module_api.GitHubEnterpriseIntegrationArgs.new;
  final GitHubIntegration = module_api.GitHubIntegration.new;
  final GitHubIntegrationArgs = module_api.GitHubIntegrationArgs.new;
  final GitLabInstance = module_api.GitLabInstance.new;
  final GitLabInstanceArgs = module_api.GitLabInstanceArgs.new;
  final GitLabIntegration = module_api.GitLabIntegration.new;
  final GitLabIntegrationArgs = module_api.GitLabIntegrationArgs.new;
  final Item = module_api.Item.new;
  final ItemArgs = module_api.ItemArgs.new;
  final OidcIssuer = module_api.OidcIssuer.new;
  final OidcIssuerArgs = module_api.OidcIssuerArgs.new;
  final OpenEnvironmentRequest = module_api.OpenEnvironmentRequest.new;
  final OpenEnvironmentRequestArgs = module_api.OpenEnvironmentRequestArgs.new;
  final OrgTemplateCollection = module_api.OrgTemplateCollection.new;
  final OrgTemplateCollectionArgs = module_api.OrgTemplateCollectionArgs.new;
  final OrgToken = module_api.OrgToken.new;
  final OrgTokenArgs = module_api.OrgTokenArgs.new;
  final OrganizationMember = module_api.OrganizationMember.new;
  final OrganizationMemberArgs = module_api.OrganizationMemberArgs.new;
  final OrganizationWebhook = module_api.OrganizationWebhook.new;
  final OrganizationWebhookArgs = module_api.OrganizationWebhookArgs.new;
  final PersonalToken = module_api.PersonalToken.new;
  final PersonalTokenArgs = module_api.PersonalTokenArgs.new;
  final Policy = module_api.Policy.new;
  final PolicyArgs = module_api.PolicyArgs.new;
  final PolicyGroup = module_api.PolicyGroup.new;
  final PolicyGroupArgs = module_api.PolicyGroupArgs.new;
  final PolicyGroupInsightsAccountAttachment =
      module_api.PolicyGroupInsightsAccountAttachment.new;
  final PolicyGroupInsightsAccountAttachmentArgs =
      module_api.PolicyGroupInsightsAccountAttachmentArgs.new;
  final PolicyGroupStackAttachment = module_api.PolicyGroupStackAttachment.new;
  final PolicyGroupStackAttachmentArgs =
      module_api.PolicyGroupStackAttachmentArgs.new;
  final Pool = module_api.Pool.new;
  final PoolArgs = module_api.PoolArgs.new;
  final RevisionTag = module_api.RevisionTag.new;
  final RevisionTagArgs = module_api.RevisionTagArgs.new;
  final Role = module_api.Role.new;
  final RoleArgs = module_api.RoleApiArgs.new;
  final SAML = module_api.SAML.new;
  final SAMLArgs = module_api.SAMLArgs.new;
  final ScheduledDeployment = module_api.ScheduledDeployment.new;
  final ScheduledDeploymentArgs = module_api.ScheduledDeploymentArgs.new;
  final ScheduledScanSettings = module_api.ScheduledScanSettings.new;
  final ScheduledScanSettingsArgs = module_api.ScheduledScanSettingsArgs.new;
  final Service = module_api.Service.new;
  final ServiceArgs = module_api.ServiceArgs.new;
  final Settings = module_api.Settings.new;
  final SettingsArgs = module_api.SettingsArgs.new;
  final Stack = module_api.Stack.new;
  final StackArgs = module_api.StackArgs.new;
  final Tag = module_api.Tag.new;
  final TagArgs = module_api.TagArgs.new;
  final Task = module_api.Task.new;
  final TaskArgs = module_api.TaskArgs.new;
  final Team = module_api.Team.new;
  final TeamArgs = module_api.TeamArgs.new;
  final TeamToken = module_api.TeamToken.new;
  final TeamTokenArgs = module_api.TeamTokenArgs.new;
  final UsageCap = module_api.UsageCap.new;
  final UsageCapArgs = module_api.UsageCapArgs.new;
  final Webhook = module_api.Webhook.new;
  final WebhookArgs = module_api.WebhookApiStacksArgs.new;
}

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final AWSOIDCConfiguration = module_index.AWSOIDCConfiguration.new;
  final AWSOIDCConfigurationArgs = module_index.AWSOIDCConfiguration.new;
  final AccessToken = module_index.AccessToken.new;
  final AccessTokenArgs = module_index.AccessTokenArgs.new;
  final AgentPool = module_index.AgentPool.new;
  final AgentPoolArgs = module_index.AgentPoolArgs.new;
  final ApprovalRule = module_index.ApprovalRule.new;
  final ApprovalRuleArgs = module_index.ApprovalRuleArgs.new;
  final ApprovalRuleConfig = module_index.ApprovalRuleConfig.new;
  final ApprovalRuleConfigArgs = module_index.ApprovalRuleConfig.new;
  final AuthPolicyDecision = module_index.AuthPolicyDecision.values;
  final AuthPolicyDefinition = module_index.AuthPolicyDefinition.new;
  final AuthPolicyDefinitionArgs = module_index.AuthPolicyDefinition.new;
  final AuthPolicyPermissionLevel =
      module_index.AuthPolicyPermissionLevel.values;
  final AuthPolicyTokenType = module_index.AuthPolicyTokenType.values;
  final AzureOIDCConfiguration = module_index.AzureOIDCConfiguration.new;
  final AzureOIDCConfigurationArgs = module_index.AzureOIDCConfiguration.new;
  final BuildAccountMatchRuleArgs = module_index.BuildAccountMatchRuleArgs.new;
  final BuildAccountMatchRuleResult =
      module_index.BuildAccountMatchRuleResult.new;
  final BuildAccountMatchRuleResultArgs =
      module_index.BuildAccountMatchRuleResult.new;
  final BuildAllowPermissionsArgs = module_index.BuildAllowPermissionsArgs.new;
  final BuildAllowPermissionsResult =
      module_index.BuildAllowPermissionsResult.new;
  final BuildAllowPermissionsResultArgs =
      module_index.BuildAllowPermissionsResult.new;
  final BuildEnvironmentScopedPermissionsArgs =
      module_index.BuildEnvironmentScopedPermissionsArgs.new;
  final BuildEnvironmentScopedPermissionsResult =
      module_index.BuildEnvironmentScopedPermissionsResult.new;
  final BuildEnvironmentScopedPermissionsResultArgs =
      module_index.BuildEnvironmentScopedPermissionsResult.new;
  final BuildInsightsAccountScopedPermissionsArgs =
      module_index.BuildInsightsAccountScopedPermissionsArgs.new;
  final BuildInsightsAccountScopedPermissionsResult =
      module_index.BuildInsightsAccountScopedPermissionsResult.new;
  final BuildInsightsAccountScopedPermissionsResultArgs =
      module_index.BuildInsightsAccountScopedPermissionsResult.new;
  final BuildRolePermissionsArgs = module_index.BuildRolePermissionsArgs.new;
  final BuildRolePermissionsResult =
      module_index.BuildRolePermissionsResult.new;
  final BuildRolePermissionsResultArgs =
      module_index.BuildRolePermissionsResult.new;
  final BuildStackMatchRuleArgs = module_index.BuildStackMatchRuleArgs.new;
  final BuildStackMatchRuleResult = module_index.BuildStackMatchRuleResult.new;
  final BuildStackMatchRuleResultArgs =
      module_index.BuildStackMatchRuleResult.new;
  final BuildStackScopedPermissionsArgs =
      module_index.BuildStackScopedPermissionsArgs.new;
  final BuildStackScopedPermissionsResult =
      module_index.BuildStackScopedPermissionsResult.new;
  final BuildStackScopedPermissionsResultArgs =
      module_index.BuildStackScopedPermissionsResult.new;
  final CloudProvider = module_index.CloudProvider.values;
  final DeploymentSchedule = module_index.DeploymentSchedule.new;
  final DeploymentScheduleArgs = module_index.DeploymentScheduleArgs.new;
  final DeploymentSettings = module_index.DeploymentSettings.new;
  final DeploymentSettingsArgs = module_index.DeploymentSettingsArgs.new;
  final DeploymentSettingsCacheOptions =
      module_index.DeploymentSettingsCacheOptions.new;
  final DeploymentSettingsCacheOptionsArgs =
      module_index.DeploymentSettingsCacheOptions.new;
  final DeploymentSettingsExecutorContext =
      module_index.DeploymentSettingsExecutorContext.new;
  final DeploymentSettingsExecutorContextArgs =
      module_index.DeploymentSettingsExecutorContext.new;
  final DeploymentSettingsExecutorImageCredentials =
      module_index.DeploymentSettingsExecutorImageCredentials.new;
  final DeploymentSettingsExecutorImageCredentialsArgs =
      module_index.DeploymentSettingsExecutorImageCredentials.new;
  final DeploymentSettingsGitAuthBasicAuth =
      module_index.DeploymentSettingsGitAuthBasicAuth.new;
  final DeploymentSettingsGitAuthBasicAuthArgs =
      module_index.DeploymentSettingsGitAuthBasicAuth.new;
  final DeploymentSettingsGitAuthSSHAuth =
      module_index.DeploymentSettingsGitAuthSSHAuth.new;
  final DeploymentSettingsGitAuthSSHAuthArgs =
      module_index.DeploymentSettingsGitAuthSSHAuth.new;
  final DeploymentSettingsGitSource =
      module_index.DeploymentSettingsGitSource.new;
  final DeploymentSettingsGitSourceArgs =
      module_index.DeploymentSettingsGitSource.new;
  final DeploymentSettingsGitSourceGitAuth =
      module_index.DeploymentSettingsGitSourceGitAuth.new;
  final DeploymentSettingsGitSourceGitAuthArgs =
      module_index.DeploymentSettingsGitSourceGitAuth.new;
  final DeploymentSettingsGithub = module_index.DeploymentSettingsGithub.new;
  final DeploymentSettingsGithubArgs =
      module_index.DeploymentSettingsGithub.new;
  final DeploymentSettingsOperationContext =
      module_index.DeploymentSettingsOperationContext.new;
  final DeploymentSettingsOperationContextArgs =
      module_index.DeploymentSettingsOperationContext.new;
  final DeploymentSettingsSourceContext =
      module_index.DeploymentSettingsSourceContext.new;
  final DeploymentSettingsSourceContextArgs =
      module_index.DeploymentSettingsSourceContext.new;
  final DeploymentSettingsVcs = module_index.DeploymentSettingsVcs.new;
  final DeploymentSettingsVcsArgs = module_index.DeploymentSettingsVcs.new;
  final DriftSchedule = module_index.DriftSchedule.new;
  final DriftScheduleArgs = module_index.DriftScheduleArgs.new;
  final EligibleApprover = module_index.EligibleApprover.new;
  final EligibleApproverArgs = module_index.EligibleApprover.new;
  final Environment = module_index.Environment.new;
  final EnvironmentArgs = module_index.EnvironmentArgs.new;
  final EnvironmentIdentifier = module_index.EnvironmentIdentifier.new;
  final EnvironmentIdentifierArgs = module_index.EnvironmentIdentifier.new;
  final EnvironmentPermission = module_index.EnvironmentPermission.values;
  final EnvironmentRotationSchedule =
      module_index.EnvironmentRotationSchedule.new;
  final EnvironmentRotationScheduleArgs =
      module_index.EnvironmentRotationScheduleArgs.new;
  final EnvironmentRotationServicePrincipal =
      module_index.EnvironmentRotationServicePrincipal.new;
  final EnvironmentRotationServicePrincipalArgs =
      module_index.EnvironmentRotationServicePrincipal.new;
  final EnvironmentRotationSettings =
      module_index.EnvironmentRotationSettings.new;
  final EnvironmentRotationSettingsArgs =
      module_index.EnvironmentRotationSettingsArgs.new;
  final EnvironmentVersionTag = module_index.EnvironmentVersionTag.new;
  final EnvironmentVersionTagArgs = module_index.EnvironmentVersionTagArgs.new;
  final GCPOIDCConfiguration = module_index.GCPOIDCConfiguration.new;
  final GCPOIDCConfigurationArgs = module_index.GCPOIDCConfiguration.new;
  final GetCurrentUserResult = module_index.GetCurrentUserResult.new;
  final GetCurrentUserResultArgs = module_index.GetCurrentUserResult.new;
  final GetEnvironmentArgs = module_index.GetEnvironmentArgs.new;
  final GetEnvironmentResult = module_index.GetEnvironmentResult.new;
  final GetEnvironmentResultArgs = module_index.GetEnvironmentResult.new;
  final GetInsightsAccountArgs = module_index.GetInsightsAccountArgs.new;
  final GetInsightsAccountResult = module_index.GetInsightsAccountResult.new;
  final GetInsightsAccountResultArgs =
      module_index.GetInsightsAccountResult.new;
  final GetInsightsAccountsArgs = module_index.GetInsightsAccountsArgs.new;
  final GetInsightsAccountsResult = module_index.GetInsightsAccountsResult.new;
  final GetInsightsAccountsResultArgs =
      module_index.GetInsightsAccountsResult.new;
  final GetOrganizationMemberArgs = module_index.GetOrganizationMemberArgs.new;
  final GetOrganizationMemberResult =
      module_index.GetOrganizationMemberResult.new;
  final GetOrganizationMemberResultArgs =
      module_index.GetOrganizationMemberResult.new;
  final GetOrganizationMembersArgs =
      module_index.GetOrganizationMembersArgs.new;
  final GetOrganizationMembersResult =
      module_index.GetOrganizationMembersResult.new;
  final GetOrganizationMembersResultArgs =
      module_index.GetOrganizationMembersResult.new;
  final GetOrganizationRoleArgs = module_index.GetOrganizationRoleArgs.new;
  final GetOrganizationRoleResult = module_index.GetOrganizationRoleResult.new;
  final GetOrganizationRoleResultArgs =
      module_index.GetOrganizationRoleResult.new;
  final GetOrganizationRoleScopesArgs =
      module_index.GetOrganizationRoleScopesArgs.new;
  final GetOrganizationRoleScopesResult =
      module_index.GetOrganizationRoleScopesResult.new;
  final GetOrganizationRoleScopesResultArgs =
      module_index.GetOrganizationRoleScopesResult.new;
  final GetOrganizationRolesArgs = module_index.GetOrganizationRolesArgs.new;
  final GetOrganizationRolesResult =
      module_index.GetOrganizationRolesResult.new;
  final GetOrganizationRolesResultArgs =
      module_index.GetOrganizationRolesResult.new;
  final GetPolicyPackArgs = module_index.GetPolicyPackArgs.new;
  final GetPolicyPackResult = module_index.GetPolicyPackResult.new;
  final GetPolicyPackResultArgs = module_index.GetPolicyPackResult.new;
  final GetPolicyPacksArgs = module_index.GetPolicyPacksArgs.new;
  final GetPolicyPacksResult = module_index.GetPolicyPacksResult.new;
  final GetPolicyPacksResultArgs = module_index.GetPolicyPacksResult.new;
  final GetStackArgs = module_index.GetStackArgs.new;
  final GetStackResult = module_index.GetStackResult.new;
  final GetStackResultArgs = module_index.GetStackResult.new;
  final InsightsAccount = module_index.InsightsAccount.new;
  final InsightsAccountArgs = module_index.InsightsAccountArgs.new;
  final InsightsAccountState = module_index.InsightsAccountState.new;
  final InsightsAccountStateArgs = module_index.InsightsAccountState.new;
  final OidcIssuer = module_index.OidcIssuer.new;
  final OidcIssuerArgs = module_index.OidcIssuerArgs.new;
  final OperationContextOIDC = module_index.OperationContextOIDC.new;
  final OperationContextOIDCArgs = module_index.OperationContextOIDC.new;
  final OperationContextOptions = module_index.OperationContextOptions.new;
  final OperationContextOptionsArgs = module_index.OperationContextOptions.new;
  final OperationContextServicePrincipal =
      module_index.OperationContextServicePrincipal.new;
  final OperationContextServicePrincipalArgs =
      module_index.OperationContextServicePrincipal.new;
  final OrgAccessToken = module_index.OrgAccessToken.new;
  final OrgAccessTokenArgs = module_index.OrgAccessTokenArgs.new;
  final OrganizationDefaultRole = module_index.OrganizationDefaultRole.new;
  final OrganizationDefaultRoleArgs =
      module_index.OrganizationDefaultRoleArgs.new;
  final OrganizationMember = module_index.OrganizationMember.new;
  final OrganizationMemberArgs = module_index.OrganizationMemberArgs.new;
  final OrganizationMemberEntityAccess =
      module_index.OrganizationMemberEntityAccess.new;
  final OrganizationMemberEntityAccessArgs =
      module_index.OrganizationMemberEntityAccessArgs.new;
  final OrganizationMemberInfo = module_index.OrganizationMemberInfo.new;
  final OrganizationMemberInfoArgs = module_index.OrganizationMemberInfo.new;
  final OrganizationRole = module_index.OrganizationRole.new;
  final OrganizationRoleArgs = module_index.OrganizationRoleArgs.new;
  final OrganizationRoleInfo = module_index.OrganizationRoleInfo.new;
  final OrganizationRoleInfoArgs = module_index.OrganizationRoleInfo.new;
  final PolicyGroup = module_index.PolicyGroup.new;
  final PolicyGroupArgs = module_index.PolicyGroupArgs.new;
  final PolicyGroupMatchRule = module_index.PolicyGroupMatchRule.new;
  final PolicyGroupMatchRuleArgs = module_index.PolicyGroupMatchRule.new;
  final PolicyGroupPolicyPackReference =
      module_index.PolicyGroupPolicyPackReference.new;
  final PolicyGroupPolicyPackReferenceArgs =
      module_index.PolicyGroupPolicyPackReference.new;
  final PolicyGroupPolicyPackReferenceInput =
      module_index.PolicyGroupPolicyPackReferenceInput.new;
  final PolicyGroupPolicyPackReferenceInputArgs =
      module_index.PolicyGroupPolicyPackReferenceInput.new;
  final PolicyGroupStackReference = module_index.PolicyGroupStackReference.new;
  final PolicyGroupStackReferenceArgs =
      module_index.PolicyGroupStackReference.new;
  final PolicyGroupTagCondition = module_index.PolicyGroupTagCondition.new;
  final PolicyGroupTagConditionArgs = module_index.PolicyGroupTagCondition.new;
  final PolicyGroupTagOperator = module_index.PolicyGroupTagOperator.values;
  final PolicyPack = module_index.PolicyPack.new;
  final PolicyPackArgs = module_index.PolicyPackArgs.new;
  final PolicyPackComplianceFrameworkInput =
      module_index.PolicyPackComplianceFrameworkInput.new;
  final PolicyPackComplianceFrameworkInputArgs =
      module_index.PolicyPackComplianceFrameworkInput.new;
  final PolicyPackPolicyInput = module_index.PolicyPackPolicyInput.new;
  final PolicyPackPolicyInputArgs = module_index.PolicyPackPolicyInput.new;
  final PolicyPackSummary = module_index.PolicyPackSummary.new;
  final PolicyPackSummaryArgs = module_index.PolicyPackSummary.new;
  final PulumiOperation = module_index.PulumiOperation.values;
  final RbacAccountScope = module_index.RbacAccountScope.values;
  final RbacEnvironmentScope = module_index.RbacEnvironmentScope.values;
  final RbacOrganizationScope = module_index.RbacOrganizationScope.values;
  final RbacPermission = module_index.RbacPermission.values;
  final RbacStackScope = module_index.RbacStackScope.values;
  final RoleAccountRule = module_index.RoleAccountRule.new;
  final RoleAccountRuleArgs = module_index.RoleAccountRule.new;
  final RoleEnvironmentRule = module_index.RoleEnvironmentRule.new;
  final RoleEnvironmentRuleArgs = module_index.RoleEnvironmentRule.new;
  final RoleScopeInfo = module_index.RoleScopeInfo.new;
  final RoleScopeInfoArgs = module_index.RoleScopeInfo.new;
  final RoleStackRule = module_index.RoleStackRule.new;
  final RoleStackRuleArgs = module_index.RoleStackRule.new;
  final ScanSchedule = module_index.ScanSchedule.values;
  final ServicePrincipal = module_index.ServicePrincipal.new;
  final ServicePrincipalArgs = module_index.ServicePrincipalArgs.new;
  final Stack = module_index.Stack.new;
  final StackArgs = module_index.StackArgs.new;
  final StackTag = module_index.StackTag.new;
  final StackTagArgs = module_index.StackTagArgs.new;
  final StackTags = module_index.StackTags.new;
  final StackTagsArgs = module_index.StackTagsArgs.new;
  final TagCondition = module_index.TagCondition.new;
  final TagConditionArgs = module_index.TagCondition.new;
  final TagOperator = module_index.TagOperator.values;
  final TargetActionType = module_index.TargetActionType.values;
  final Team = module_index.Team.new;
  final TeamAccessToken = module_index.TeamAccessToken.new;
  final TeamAccessTokenArgs = module_index.TeamAccessTokenArgs.new;
  final TeamArgs = module_index.TeamArgs.new;
  final TeamEnvironmentPermission = module_index.TeamEnvironmentPermission.new;
  final TeamEnvironmentPermissionArgs =
      module_index.TeamEnvironmentPermissionArgs.new;
  final TeamRoleAssignment = module_index.TeamRoleAssignment.new;
  final TeamRoleAssignmentArgs = module_index.TeamRoleAssignmentArgs.new;
  final TeamStackPermission = module_index.TeamStackPermission.new;
  final TeamStackPermissionArgs = module_index.TeamStackPermissionArgs.new;
  final TeamStackPermissionScope = module_index.TeamStackPermissionScope.values;
  final TemplateSource = module_index.TemplateSource.new;
  final TemplateSourceArgs = module_index.TemplateSourceArgs.new;
  final TemplateSourceDestination = module_index.TemplateSourceDestination.new;
  final TemplateSourceDestinationArgs =
      module_index.TemplateSourceDestination.new;
  final TtlSchedule = module_index.TtlSchedule.new;
  final TtlScheduleArgs = module_index.TtlScheduleArgs.new;
  final Webhook = module_index.Webhook.new;
  final WebhookArgs = module_index.WebhookArgs.new;
  final WebhookFilters = module_index.WebhookFilters.values;
  final WebhookFormat = module_index.WebhookFormat.values;
  final WebhookGroup = module_index.WebhookGroup.values;
  final buildAccountMatchRule = module_index.buildAccountMatchRule;
  final buildAccountMatchRuleOutput = module_index.buildAccountMatchRuleOutput;
  final buildAllowPermissions = module_index.buildAllowPermissions;
  final buildAllowPermissionsOutput = module_index.buildAllowPermissionsOutput;
  final buildEnvironmentScopedPermissions =
      module_index.buildEnvironmentScopedPermissions;
  final buildEnvironmentScopedPermissionsOutput =
      module_index.buildEnvironmentScopedPermissionsOutput;
  final buildInsightsAccountScopedPermissions =
      module_index.buildInsightsAccountScopedPermissions;
  final buildInsightsAccountScopedPermissionsOutput =
      module_index.buildInsightsAccountScopedPermissionsOutput;
  final buildRolePermissions = module_index.buildRolePermissions;
  final buildRolePermissionsOutput = module_index.buildRolePermissionsOutput;
  final buildStackMatchRule = module_index.buildStackMatchRule;
  final buildStackMatchRuleOutput = module_index.buildStackMatchRuleOutput;
  final buildStackScopedPermissions = module_index.buildStackScopedPermissions;
  final buildStackScopedPermissionsOutput =
      module_index.buildStackScopedPermissionsOutput;
  final getCurrentUser = module_index.getCurrentUser;
  final getCurrentUserOutput = module_index.getCurrentUserOutput;
  final getEnvironment = module_index.getEnvironment;
  final getEnvironmentOutput = module_index.getEnvironmentOutput;
  final getInsightsAccount = module_index.getInsightsAccount;
  final getInsightsAccountOutput = module_index.getInsightsAccountOutput;
  final getInsightsAccounts = module_index.getInsightsAccounts;
  final getInsightsAccountsOutput = module_index.getInsightsAccountsOutput;
  final getOrganizationMember = module_index.getOrganizationMember;
  final getOrganizationMemberOutput = module_index.getOrganizationMemberOutput;
  final getOrganizationMembers = module_index.getOrganizationMembers;
  final getOrganizationMembersOutput =
      module_index.getOrganizationMembersOutput;
  final getOrganizationRole = module_index.getOrganizationRole;
  final getOrganizationRoleOutput = module_index.getOrganizationRoleOutput;
  final getOrganizationRoleScopes = module_index.getOrganizationRoleScopes;
  final getOrganizationRoleScopesOutput =
      module_index.getOrganizationRoleScopesOutput;
  final getOrganizationRoles = module_index.getOrganizationRoles;
  final getOrganizationRolesOutput = module_index.getOrganizationRolesOutput;
  final getPolicyPack = module_index.getPolicyPack;
  final getPolicyPackOutput = module_index.getPolicyPackOutput;
  final getPolicyPacks = module_index.getPolicyPacks;
  final getPolicyPacksOutput = module_index.getPolicyPacksOutput;
  final getStack = module_index.getStack;
  final getStackOutput = module_index.getStackOutput;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final ProviderArgs = module_providers.ProviderArgs.new;
  final Pulumiservice = module_providers.ProviderProvider.new;
  final PulumiserviceArgs = module_providers.ProviderArgs.new;
}
