// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_azuread/index.dart' as module_index;
import 'package:pulumi_azuread/providers.dart' as module_providers;

final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final AccessPackage = module_index.AccessPackage.new;
  final AccessPackageArgs = module_index.AccessPackageArgs.new;
  final AccessPackageAssignmentPolicy =
      module_index.AccessPackageAssignmentPolicy.new;
  final AccessPackageAssignmentPolicyApprovalSettings =
      module_index.AccessPackageAssignmentPolicyApprovalSettings.new;
  final AccessPackageAssignmentPolicyApprovalSettingsApprovalStage =
      module_index
          .AccessPackageAssignmentPolicyApprovalSettingsApprovalStage
          .new;
  final AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApprover =
      module_index
          .AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApprover
          .new;
  final AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApproverArgs =
      module_index
          .AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApprover
          .new;
  final AccessPackageAssignmentPolicyApprovalSettingsApprovalStageArgs =
      module_index
          .AccessPackageAssignmentPolicyApprovalSettingsApprovalStage
          .new;
  final AccessPackageAssignmentPolicyApprovalSettingsApprovalStagePrimaryApprover =
      module_index
          .AccessPackageAssignmentPolicyApprovalSettingsApprovalStagePrimaryApprover
          .new;
  final AccessPackageAssignmentPolicyApprovalSettingsApprovalStagePrimaryApproverArgs =
      module_index
          .AccessPackageAssignmentPolicyApprovalSettingsApprovalStagePrimaryApprover
          .new;
  final AccessPackageAssignmentPolicyApprovalSettingsArgs =
      module_index.AccessPackageAssignmentPolicyApprovalSettings.new;
  final AccessPackageAssignmentPolicyArgs =
      module_index.AccessPackageAssignmentPolicyArgs.new;
  final AccessPackageAssignmentPolicyAssignmentReviewSettings =
      module_index.AccessPackageAssignmentPolicyAssignmentReviewSettings.new;
  final AccessPackageAssignmentPolicyAssignmentReviewSettingsArgs =
      module_index.AccessPackageAssignmentPolicyAssignmentReviewSettings.new;
  final AccessPackageAssignmentPolicyAssignmentReviewSettingsReviewer =
      module_index
          .AccessPackageAssignmentPolicyAssignmentReviewSettingsReviewer
          .new;
  final AccessPackageAssignmentPolicyAssignmentReviewSettingsReviewerArgs =
      module_index
          .AccessPackageAssignmentPolicyAssignmentReviewSettingsReviewer
          .new;
  final AccessPackageAssignmentPolicyQuestion =
      module_index.AccessPackageAssignmentPolicyQuestion.new;
  final AccessPackageAssignmentPolicyQuestionArgs =
      module_index.AccessPackageAssignmentPolicyQuestion.new;
  final AccessPackageAssignmentPolicyQuestionChoice =
      module_index.AccessPackageAssignmentPolicyQuestionChoice.new;
  final AccessPackageAssignmentPolicyQuestionChoiceArgs =
      module_index.AccessPackageAssignmentPolicyQuestionChoice.new;
  final AccessPackageAssignmentPolicyQuestionChoiceDisplayValue =
      module_index.AccessPackageAssignmentPolicyQuestionChoiceDisplayValue.new;
  final AccessPackageAssignmentPolicyQuestionChoiceDisplayValueArgs =
      module_index.AccessPackageAssignmentPolicyQuestionChoiceDisplayValue.new;
  final AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedText =
      module_index
          .AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedText
          .new;
  final AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedTextArgs =
      module_index
          .AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedText
          .new;
  final AccessPackageAssignmentPolicyQuestionText =
      module_index.AccessPackageAssignmentPolicyQuestionText.new;
  final AccessPackageAssignmentPolicyQuestionTextArgs =
      module_index.AccessPackageAssignmentPolicyQuestionText.new;
  final AccessPackageAssignmentPolicyQuestionTextLocalizedText =
      module_index.AccessPackageAssignmentPolicyQuestionTextLocalizedText.new;
  final AccessPackageAssignmentPolicyQuestionTextLocalizedTextArgs =
      module_index.AccessPackageAssignmentPolicyQuestionTextLocalizedText.new;
  final AccessPackageAssignmentPolicyRequestorSettings =
      module_index.AccessPackageAssignmentPolicyRequestorSettings.new;
  final AccessPackageAssignmentPolicyRequestorSettingsArgs =
      module_index.AccessPackageAssignmentPolicyRequestorSettings.new;
  final AccessPackageAssignmentPolicyRequestorSettingsRequestor =
      module_index.AccessPackageAssignmentPolicyRequestorSettingsRequestor.new;
  final AccessPackageAssignmentPolicyRequestorSettingsRequestorArgs =
      module_index.AccessPackageAssignmentPolicyRequestorSettingsRequestor.new;
  final AccessPackageAssignmentPolicyState =
      module_index.AccessPackageAssignmentPolicyState.new;
  final AccessPackageAssignmentPolicyStateArgs =
      module_index.AccessPackageAssignmentPolicyState.new;
  final AccessPackageCatalog = module_index.AccessPackageCatalog.new;
  final AccessPackageCatalogArgs = module_index.AccessPackageCatalogArgs.new;
  final AccessPackageCatalogRoleAssignment =
      module_index.AccessPackageCatalogRoleAssignment.new;
  final AccessPackageCatalogRoleAssignmentArgs =
      module_index.AccessPackageCatalogRoleAssignmentArgs.new;
  final AccessPackageCatalogRoleAssignmentState =
      module_index.AccessPackageCatalogRoleAssignmentState.new;
  final AccessPackageCatalogRoleAssignmentStateArgs =
      module_index.AccessPackageCatalogRoleAssignmentState.new;
  final AccessPackageCatalogState = module_index.AccessPackageCatalogState.new;
  final AccessPackageCatalogStateArgs =
      module_index.AccessPackageCatalogState.new;
  final AccessPackageResourceCatalogAssociation =
      module_index.AccessPackageResourceCatalogAssociation.new;
  final AccessPackageResourceCatalogAssociationArgs =
      module_index.AccessPackageResourceCatalogAssociationArgs.new;
  final AccessPackageResourceCatalogAssociationState =
      module_index.AccessPackageResourceCatalogAssociationState.new;
  final AccessPackageResourceCatalogAssociationStateArgs =
      module_index.AccessPackageResourceCatalogAssociationState.new;
  final AccessPackageResourcePackageAssociation =
      module_index.AccessPackageResourcePackageAssociation.new;
  final AccessPackageResourcePackageAssociationArgs =
      module_index.AccessPackageResourcePackageAssociationArgs.new;
  final AccessPackageResourcePackageAssociationState =
      module_index.AccessPackageResourcePackageAssociationState.new;
  final AccessPackageResourcePackageAssociationStateArgs =
      module_index.AccessPackageResourcePackageAssociationState.new;
  final AccessPackageState = module_index.AccessPackageState.new;
  final AccessPackageStateArgs = module_index.AccessPackageState.new;
  final AdministrativeUnit = module_index.AdministrativeUnit.new;
  final AdministrativeUnitArgs = module_index.AdministrativeUnitArgs.new;
  final AdministrativeUnitMember = module_index.AdministrativeUnitMember.new;
  final AdministrativeUnitMemberArgs =
      module_index.AdministrativeUnitMemberArgs.new;
  final AdministrativeUnitMemberState =
      module_index.AdministrativeUnitMemberState.new;
  final AdministrativeUnitMemberStateArgs =
      module_index.AdministrativeUnitMemberState.new;
  final AdministrativeUnitRoleMember =
      module_index.AdministrativeUnitRoleMember.new;
  final AdministrativeUnitRoleMemberArgs =
      module_index.AdministrativeUnitRoleMemberArgs.new;
  final AdministrativeUnitRoleMemberState =
      module_index.AdministrativeUnitRoleMemberState.new;
  final AdministrativeUnitRoleMemberStateArgs =
      module_index.AdministrativeUnitRoleMemberState.new;
  final AdministrativeUnitState = module_index.AdministrativeUnitState.new;
  final AdministrativeUnitStateArgs = module_index.AdministrativeUnitState.new;
  final AppRoleAssignment = module_index.AppRoleAssignment.new;
  final AppRoleAssignmentArgs = module_index.AppRoleAssignmentArgs.new;
  final AppRoleAssignmentState = module_index.AppRoleAssignmentState.new;
  final AppRoleAssignmentStateArgs = module_index.AppRoleAssignmentState.new;
  final Application = module_index.Application.new;
  final ApplicationApi = module_index.ApplicationApi.new;
  final ApplicationApiAccess = module_index.ApplicationApiAccess.new;
  final ApplicationApiAccessArgs = module_index.ApplicationApiAccessArgs.new;
  final ApplicationApiAccessState = module_index.ApplicationApiAccessState.new;
  final ApplicationApiAccessStateArgs =
      module_index.ApplicationApiAccessState.new;
  final ApplicationApiArgs = module_index.ApplicationApi.new;
  final ApplicationApiOauth2PermissionScope =
      module_index.ApplicationApiOauth2PermissionScope.new;
  final ApplicationApiOauth2PermissionScopeArgs =
      module_index.ApplicationApiOauth2PermissionScope.new;
  final ApplicationAppRole = module_index.ApplicationAppRole.new;
  final ApplicationAppRoleArgs = module_index.ApplicationAppRole.new;
  final ApplicationAppRoleState = module_index.ApplicationAppRoleState.new;
  final ApplicationAppRoleStateArgs = module_index.ApplicationAppRoleState.new;
  final ApplicationArgs = module_index.ApplicationArgs.new;
  final ApplicationCertificate = module_index.ApplicationCertificate.new;
  final ApplicationCertificateArgs =
      module_index.ApplicationCertificateArgs.new;
  final ApplicationCertificateState =
      module_index.ApplicationCertificateState.new;
  final ApplicationCertificateStateArgs =
      module_index.ApplicationCertificateState.new;
  final ApplicationFallbackPublicClient =
      module_index.ApplicationFallbackPublicClient.new;
  final ApplicationFallbackPublicClientArgs =
      module_index.ApplicationFallbackPublicClientArgs.new;
  final ApplicationFallbackPublicClientState =
      module_index.ApplicationFallbackPublicClientState.new;
  final ApplicationFallbackPublicClientStateArgs =
      module_index.ApplicationFallbackPublicClientState.new;
  final ApplicationFeatureTag = module_index.ApplicationFeatureTag.new;
  final ApplicationFeatureTagArgs = module_index.ApplicationFeatureTag.new;
  final ApplicationFederatedIdentityCredential =
      module_index.ApplicationFederatedIdentityCredential.new;
  final ApplicationFederatedIdentityCredentialArgs =
      module_index.ApplicationFederatedIdentityCredentialArgs.new;
  final ApplicationFederatedIdentityCredentialState =
      module_index.ApplicationFederatedIdentityCredentialState.new;
  final ApplicationFederatedIdentityCredentialStateArgs =
      module_index.ApplicationFederatedIdentityCredentialState.new;
  final ApplicationFlexibleFederatedIdentityCredential =
      module_index.ApplicationFlexibleFederatedIdentityCredential.new;
  final ApplicationFlexibleFederatedIdentityCredentialArgs =
      module_index.ApplicationFlexibleFederatedIdentityCredentialArgs.new;
  final ApplicationFlexibleFederatedIdentityCredentialState =
      module_index.ApplicationFlexibleFederatedIdentityCredentialState.new;
  final ApplicationFlexibleFederatedIdentityCredentialStateArgs =
      module_index.ApplicationFlexibleFederatedIdentityCredentialState.new;
  final ApplicationFromTemplate = module_index.ApplicationFromTemplate.new;
  final ApplicationFromTemplateArgs =
      module_index.ApplicationFromTemplateArgs.new;
  final ApplicationFromTemplateState =
      module_index.ApplicationFromTemplateState.new;
  final ApplicationFromTemplateStateArgs =
      module_index.ApplicationFromTemplateState.new;
  final ApplicationIdentifierUri = module_index.ApplicationIdentifierUri.new;
  final ApplicationIdentifierUriArgs =
      module_index.ApplicationIdentifierUriArgs.new;
  final ApplicationIdentifierUriState =
      module_index.ApplicationIdentifierUriState.new;
  final ApplicationIdentifierUriStateArgs =
      module_index.ApplicationIdentifierUriState.new;
  final ApplicationKnownClients = module_index.ApplicationKnownClients.new;
  final ApplicationKnownClientsArgs =
      module_index.ApplicationKnownClientsArgs.new;
  final ApplicationKnownClientsState =
      module_index.ApplicationKnownClientsState.new;
  final ApplicationKnownClientsStateArgs =
      module_index.ApplicationKnownClientsState.new;
  final ApplicationOptionalClaims = module_index.ApplicationOptionalClaims.new;
  final ApplicationOptionalClaimsAccessToken =
      module_index.ApplicationOptionalClaimsAccessToken.new;
  final ApplicationOptionalClaimsAccessTokenArgs =
      module_index.ApplicationOptionalClaimsAccessToken.new;
  final ApplicationOptionalClaimsArgs =
      module_index.ApplicationOptionalClaims.new;
  final ApplicationOptionalClaimsIdToken =
      module_index.ApplicationOptionalClaimsIdToken.new;
  final ApplicationOptionalClaimsIdTokenArgs =
      module_index.ApplicationOptionalClaimsIdToken.new;
  final ApplicationOptionalClaimsSaml2Token =
      module_index.ApplicationOptionalClaimsSaml2Token.new;
  final ApplicationOptionalClaimsSaml2TokenArgs =
      module_index.ApplicationOptionalClaimsSaml2Token.new;
  final ApplicationOptionalClaimsState =
      module_index.ApplicationOptionalClaimsState.new;
  final ApplicationOptionalClaimsStateArgs =
      module_index.ApplicationOptionalClaimsState.new;
  final ApplicationOwner = module_index.ApplicationOwner.new;
  final ApplicationOwnerArgs = module_index.ApplicationOwnerArgs.new;
  final ApplicationOwnerState = module_index.ApplicationOwnerState.new;
  final ApplicationOwnerStateArgs = module_index.ApplicationOwnerState.new;
  final ApplicationPassword = module_index.ApplicationPassword.new;
  final ApplicationPasswordArgs = module_index.ApplicationPassword.new;
  final ApplicationPasswordState = module_index.ApplicationPasswordState.new;
  final ApplicationPasswordStateArgs =
      module_index.ApplicationPasswordState.new;
  final ApplicationPermissionScope =
      module_index.ApplicationPermissionScope.new;
  final ApplicationPermissionScopeArgs =
      module_index.ApplicationPermissionScopeArgs.new;
  final ApplicationPermissionScopeState =
      module_index.ApplicationPermissionScopeState.new;
  final ApplicationPermissionScopeStateArgs =
      module_index.ApplicationPermissionScopeState.new;
  final ApplicationPreAuthorized = module_index.ApplicationPreAuthorized.new;
  final ApplicationPreAuthorizedArgs =
      module_index.ApplicationPreAuthorizedArgs.new;
  final ApplicationPreAuthorizedState =
      module_index.ApplicationPreAuthorizedState.new;
  final ApplicationPreAuthorizedStateArgs =
      module_index.ApplicationPreAuthorizedState.new;
  final ApplicationPublicClient = module_index.ApplicationPublicClient.new;
  final ApplicationPublicClientArgs = module_index.ApplicationPublicClient.new;
  final ApplicationRedirectUris = module_index.ApplicationRedirectUris.new;
  final ApplicationRedirectUrisArgs =
      module_index.ApplicationRedirectUrisArgs.new;
  final ApplicationRedirectUrisState =
      module_index.ApplicationRedirectUrisState.new;
  final ApplicationRedirectUrisStateArgs =
      module_index.ApplicationRedirectUrisState.new;
  final ApplicationRegistration = module_index.ApplicationRegistration.new;
  final ApplicationRegistrationArgs =
      module_index.ApplicationRegistrationArgs.new;
  final ApplicationRegistrationState =
      module_index.ApplicationRegistrationState.new;
  final ApplicationRegistrationStateArgs =
      module_index.ApplicationRegistrationState.new;
  final ApplicationRequiredResourceAccess =
      module_index.ApplicationRequiredResourceAccess.new;
  final ApplicationRequiredResourceAccessArgs =
      module_index.ApplicationRequiredResourceAccess.new;
  final ApplicationRequiredResourceAccessResourceAccess =
      module_index.ApplicationRequiredResourceAccessResourceAccess.new;
  final ApplicationRequiredResourceAccessResourceAccessArgs =
      module_index.ApplicationRequiredResourceAccessResourceAccess.new;
  final ApplicationSinglePageApplication =
      module_index.ApplicationSinglePageApplication.new;
  final ApplicationSinglePageApplicationArgs =
      module_index.ApplicationSinglePageApplication.new;
  final ApplicationState = module_index.ApplicationState.new;
  final ApplicationStateArgs = module_index.ApplicationState.new;
  final ApplicationWeb = module_index.ApplicationWeb.new;
  final ApplicationWebArgs = module_index.ApplicationWeb.new;
  final ApplicationWebImplicitGrant =
      module_index.ApplicationWebImplicitGrant.new;
  final ApplicationWebImplicitGrantArgs =
      module_index.ApplicationWebImplicitGrant.new;
  final AuthenticationStrengthPolicy =
      module_index.AuthenticationStrengthPolicy.new;
  final AuthenticationStrengthPolicyArgs =
      module_index.AuthenticationStrengthPolicyArgs.new;
  final AuthenticationStrengthPolicyFido2CombinationConfiguration = module_index
      .AuthenticationStrengthPolicyFido2CombinationConfiguration
      .new;
  final AuthenticationStrengthPolicyFido2CombinationConfigurationArgs =
      module_index
          .AuthenticationStrengthPolicyFido2CombinationConfigurationArgs
          .new;
  final AuthenticationStrengthPolicyFido2CombinationConfigurationState =
      module_index
          .AuthenticationStrengthPolicyFido2CombinationConfigurationState
          .new;
  final AuthenticationStrengthPolicyFido2CombinationConfigurationStateArgs =
      module_index
          .AuthenticationStrengthPolicyFido2CombinationConfigurationState
          .new;
  final AuthenticationStrengthPolicyState =
      module_index.AuthenticationStrengthPolicyState.new;
  final AuthenticationStrengthPolicyStateArgs =
      module_index.AuthenticationStrengthPolicyState.new;
  final AuthenticationStrengthPolicyX509CombinationConfiguration =
      module_index.AuthenticationStrengthPolicyX509CombinationConfiguration.new;
  final AuthenticationStrengthPolicyX509CombinationConfigurationArgs =
      module_index
          .AuthenticationStrengthPolicyX509CombinationConfigurationArgs
          .new;
  final AuthenticationStrengthPolicyX509CombinationConfigurationState =
      module_index
          .AuthenticationStrengthPolicyX509CombinationConfigurationState
          .new;
  final AuthenticationStrengthPolicyX509CombinationConfigurationStateArgs =
      module_index
          .AuthenticationStrengthPolicyX509CombinationConfigurationState
          .new;
  final ClaimsMappingPolicy = module_index.ClaimsMappingPolicy.new;
  final ClaimsMappingPolicyArgs = module_index.ClaimsMappingPolicyArgs.new;
  final ClaimsMappingPolicyState = module_index.ClaimsMappingPolicyState.new;
  final ClaimsMappingPolicyStateArgs =
      module_index.ClaimsMappingPolicyState.new;
  final ConditionalAccessPolicy = module_index.ConditionalAccessPolicy.new;
  final ConditionalAccessPolicyArgs =
      module_index.ConditionalAccessPolicyArgs.new;
  final ConditionalAccessPolicyConditions =
      module_index.ConditionalAccessPolicyConditions.new;
  final ConditionalAccessPolicyConditionsApplications =
      module_index.ConditionalAccessPolicyConditionsApplications.new;
  final ConditionalAccessPolicyConditionsApplicationsArgs =
      module_index.ConditionalAccessPolicyConditionsApplications.new;
  final ConditionalAccessPolicyConditionsApplicationsFilter =
      module_index.ConditionalAccessPolicyConditionsApplicationsFilter.new;
  final ConditionalAccessPolicyConditionsApplicationsFilterArgs =
      module_index.ConditionalAccessPolicyConditionsApplicationsFilter.new;
  final ConditionalAccessPolicyConditionsArgs =
      module_index.ConditionalAccessPolicyConditions.new;
  final ConditionalAccessPolicyConditionsClientApplications =
      module_index.ConditionalAccessPolicyConditionsClientApplications.new;
  final ConditionalAccessPolicyConditionsClientApplicationsArgs =
      module_index.ConditionalAccessPolicyConditionsClientApplications.new;
  final ConditionalAccessPolicyConditionsClientApplicationsFilter = module_index
      .ConditionalAccessPolicyConditionsClientApplicationsFilter
      .new;
  final ConditionalAccessPolicyConditionsClientApplicationsFilterArgs =
      module_index
          .ConditionalAccessPolicyConditionsClientApplicationsFilter
          .new;
  final ConditionalAccessPolicyConditionsDevices =
      module_index.ConditionalAccessPolicyConditionsDevices.new;
  final ConditionalAccessPolicyConditionsDevicesArgs =
      module_index.ConditionalAccessPolicyConditionsDevices.new;
  final ConditionalAccessPolicyConditionsDevicesFilter =
      module_index.ConditionalAccessPolicyConditionsDevicesFilter.new;
  final ConditionalAccessPolicyConditionsDevicesFilterArgs =
      module_index.ConditionalAccessPolicyConditionsDevicesFilter.new;
  final ConditionalAccessPolicyConditionsLocations =
      module_index.ConditionalAccessPolicyConditionsLocations.new;
  final ConditionalAccessPolicyConditionsLocationsArgs =
      module_index.ConditionalAccessPolicyConditionsLocations.new;
  final ConditionalAccessPolicyConditionsPlatforms =
      module_index.ConditionalAccessPolicyConditionsPlatforms.new;
  final ConditionalAccessPolicyConditionsPlatformsArgs =
      module_index.ConditionalAccessPolicyConditionsPlatforms.new;
  final ConditionalAccessPolicyConditionsUsers =
      module_index.ConditionalAccessPolicyConditionsUsers.new;
  final ConditionalAccessPolicyConditionsUsersArgs =
      module_index.ConditionalAccessPolicyConditionsUsers.new;
  final ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUser =
      module_index
          .ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUser
          .new;
  final ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUserArgs =
      module_index
          .ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUser
          .new;
  final ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUserExternalTenant =
      module_index
          .ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUserExternalTenant
          .new;
  final ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUserExternalTenantArgs =
      module_index
          .ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUserExternalTenant
          .new;
  final ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUser =
      module_index
          .ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUser
          .new;
  final ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserArgs =
      module_index
          .ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUser
          .new;
  final ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenant =
      module_index
          .ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenant
          .new;
  final ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenantArgs =
      module_index
          .ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenant
          .new;
  final ConditionalAccessPolicyGrantControls =
      module_index.ConditionalAccessPolicyGrantControls.new;
  final ConditionalAccessPolicyGrantControlsArgs =
      module_index.ConditionalAccessPolicyGrantControls.new;
  final ConditionalAccessPolicySessionControls =
      module_index.ConditionalAccessPolicySessionControls.new;
  final ConditionalAccessPolicySessionControlsArgs =
      module_index.ConditionalAccessPolicySessionControls.new;
  final ConditionalAccessPolicyState =
      module_index.ConditionalAccessPolicyState.new;
  final ConditionalAccessPolicyStateArgs =
      module_index.ConditionalAccessPolicyState.new;
  final CustomDirectoryRole = module_index.CustomDirectoryRole.new;
  final CustomDirectoryRoleArgs = module_index.CustomDirectoryRoleArgs.new;
  final CustomDirectoryRolePermission =
      module_index.CustomDirectoryRolePermission.new;
  final CustomDirectoryRolePermissionArgs =
      module_index.CustomDirectoryRolePermission.new;
  final CustomDirectoryRoleState = module_index.CustomDirectoryRoleState.new;
  final CustomDirectoryRoleStateArgs =
      module_index.CustomDirectoryRoleState.new;
  final DirectoryRole = module_index.DirectoryRole.new;
  final DirectoryRoleArgs = module_index.DirectoryRoleArgs.new;
  final DirectoryRoleAssignment = module_index.DirectoryRoleAssignment.new;
  final DirectoryRoleAssignmentArgs =
      module_index.DirectoryRoleAssignmentArgs.new;
  final DirectoryRoleAssignmentState =
      module_index.DirectoryRoleAssignmentState.new;
  final DirectoryRoleAssignmentStateArgs =
      module_index.DirectoryRoleAssignmentState.new;
  final DirectoryRoleEligibilityScheduleRequest =
      module_index.DirectoryRoleEligibilityScheduleRequest.new;
  final DirectoryRoleEligibilityScheduleRequestArgs =
      module_index.DirectoryRoleEligibilityScheduleRequestArgs.new;
  final DirectoryRoleEligibilityScheduleRequestState =
      module_index.DirectoryRoleEligibilityScheduleRequestState.new;
  final DirectoryRoleEligibilityScheduleRequestStateArgs =
      module_index.DirectoryRoleEligibilityScheduleRequestState.new;
  final DirectoryRoleMember = module_index.DirectoryRoleMember.new;
  final DirectoryRoleMemberArgs = module_index.DirectoryRoleMemberArgs.new;
  final DirectoryRoleMemberState = module_index.DirectoryRoleMemberState.new;
  final DirectoryRoleMemberStateArgs =
      module_index.DirectoryRoleMemberState.new;
  final DirectoryRoleState = module_index.DirectoryRoleState.new;
  final DirectoryRoleStateArgs = module_index.DirectoryRoleState.new;
  final GetAccessPackageArgs = module_index.GetAccessPackageArgs.new;
  final GetAccessPackageCatalogArgs =
      module_index.GetAccessPackageCatalogArgs.new;
  final GetAccessPackageCatalogResult =
      module_index.GetAccessPackageCatalogResult.new;
  final GetAccessPackageCatalogResultArgs =
      module_index.GetAccessPackageCatalogResult.new;
  final GetAccessPackageCatalogRoleArgs =
      module_index.GetAccessPackageCatalogRoleArgs.new;
  final GetAccessPackageCatalogRoleResult =
      module_index.GetAccessPackageCatalogRoleResult.new;
  final GetAccessPackageCatalogRoleResultArgs =
      module_index.GetAccessPackageCatalogRoleResult.new;
  final GetAccessPackageResult = module_index.GetAccessPackageResult.new;
  final GetAccessPackageResultArgs = module_index.GetAccessPackageResult.new;
  final GetAdministrativeUnitArgs = module_index.GetAdministrativeUnitArgs.new;
  final GetAdministrativeUnitResult =
      module_index.GetAdministrativeUnitResult.new;
  final GetAdministrativeUnitResultArgs =
      module_index.GetAdministrativeUnitResult.new;
  final GetApplicationApi = module_index.GetApplicationApi.new;
  final GetApplicationApiArgs = module_index.GetApplicationApi.new;
  final GetApplicationApiOauth2PermissionScope =
      module_index.GetApplicationApiOauth2PermissionScope.new;
  final GetApplicationApiOauth2PermissionScopeArgs =
      module_index.GetApplicationApiOauth2PermissionScope.new;
  final GetApplicationAppRole = module_index.GetApplicationAppRole.new;
  final GetApplicationAppRoleArgs = module_index.GetApplicationAppRole.new;
  final GetApplicationArgs = module_index.GetApplicationArgs.new;
  final GetApplicationFeatureTag = module_index.GetApplicationFeatureTag.new;
  final GetApplicationFeatureTagArgs =
      module_index.GetApplicationFeatureTag.new;
  final GetApplicationOptionalClaim =
      module_index.GetApplicationOptionalClaim.new;
  final GetApplicationOptionalClaimAccessToken =
      module_index.GetApplicationOptionalClaimAccessToken.new;
  final GetApplicationOptionalClaimAccessTokenArgs =
      module_index.GetApplicationOptionalClaimAccessToken.new;
  final GetApplicationOptionalClaimArgs =
      module_index.GetApplicationOptionalClaim.new;
  final GetApplicationOptionalClaimIdToken =
      module_index.GetApplicationOptionalClaimIdToken.new;
  final GetApplicationOptionalClaimIdTokenArgs =
      module_index.GetApplicationOptionalClaimIdToken.new;
  final GetApplicationOptionalClaimSaml2Token =
      module_index.GetApplicationOptionalClaimSaml2Token.new;
  final GetApplicationOptionalClaimSaml2TokenArgs =
      module_index.GetApplicationOptionalClaimSaml2Token.new;
  final GetApplicationPublicClient =
      module_index.GetApplicationPublicClient.new;
  final GetApplicationPublicClientArgs =
      module_index.GetApplicationPublicClient.new;
  final GetApplicationPublishedAppIdsResult =
      module_index.GetApplicationPublishedAppIdsResult.new;
  final GetApplicationPublishedAppIdsResultArgs =
      module_index.GetApplicationPublishedAppIdsResult.new;
  final GetApplicationRequiredResourceAccess =
      module_index.GetApplicationRequiredResourceAccess.new;
  final GetApplicationRequiredResourceAccessArgs =
      module_index.GetApplicationRequiredResourceAccess.new;
  final GetApplicationRequiredResourceAccessResourceAccess =
      module_index.GetApplicationRequiredResourceAccessResourceAccess.new;
  final GetApplicationRequiredResourceAccessResourceAccessArgs =
      module_index.GetApplicationRequiredResourceAccessResourceAccess.new;
  final GetApplicationResult = module_index.GetApplicationResult.new;
  final GetApplicationResultArgs = module_index.GetApplicationResult.new;
  final GetApplicationSinglePageApplication =
      module_index.GetApplicationSinglePageApplication.new;
  final GetApplicationSinglePageApplicationArgs =
      module_index.GetApplicationSinglePageApplication.new;
  final GetApplicationTemplateArgs =
      module_index.GetApplicationTemplateArgs.new;
  final GetApplicationTemplateResult =
      module_index.GetApplicationTemplateResult.new;
  final GetApplicationTemplateResultArgs =
      module_index.GetApplicationTemplateResult.new;
  final GetApplicationWeb = module_index.GetApplicationWeb.new;
  final GetApplicationWebArgs = module_index.GetApplicationWeb.new;
  final GetApplicationWebImplicitGrant =
      module_index.GetApplicationWebImplicitGrant.new;
  final GetApplicationWebImplicitGrantArgs =
      module_index.GetApplicationWebImplicitGrant.new;
  final GetAuthenticationStrengthPolicyArgs =
      module_index.GetAuthenticationStrengthPolicyArgs.new;
  final GetAuthenticationStrengthPolicyCombinationConfiguration =
      module_index.GetAuthenticationStrengthPolicyCombinationConfiguration.new;
  final GetAuthenticationStrengthPolicyCombinationConfigurationArgs =
      module_index.GetAuthenticationStrengthPolicyCombinationConfiguration.new;
  final GetAuthenticationStrengthPolicyResult =
      module_index.GetAuthenticationStrengthPolicyResult.new;
  final GetAuthenticationStrengthPolicyResultArgs =
      module_index.GetAuthenticationStrengthPolicyResult.new;
  final GetClientConfigResult = module_index.GetClientConfigResult.new;
  final GetClientConfigResultArgs = module_index.GetClientConfigResult.new;
  final GetDirectoryObjectArgs = module_index.GetDirectoryObjectArgs.new;
  final GetDirectoryObjectResult = module_index.GetDirectoryObjectResult.new;
  final GetDirectoryObjectResultArgs =
      module_index.GetDirectoryObjectResult.new;
  final GetDirectoryRoleTemplatesResult =
      module_index.GetDirectoryRoleTemplatesResult.new;
  final GetDirectoryRoleTemplatesResultArgs =
      module_index.GetDirectoryRoleTemplatesResult.new;
  final GetDirectoryRoleTemplatesRoleTemplate =
      module_index.GetDirectoryRoleTemplatesRoleTemplate.new;
  final GetDirectoryRoleTemplatesRoleTemplateArgs =
      module_index.GetDirectoryRoleTemplatesRoleTemplate.new;
  final GetDirectoryRolesResult = module_index.GetDirectoryRolesResult.new;
  final GetDirectoryRolesResultArgs = module_index.GetDirectoryRolesResult.new;
  final GetDirectoryRolesRole = module_index.GetDirectoryRolesRole.new;
  final GetDirectoryRolesRoleArgs = module_index.GetDirectoryRolesRole.new;
  final GetDomainsArgs = module_index.GetDomainsArgs.new;
  final GetDomainsDomain = module_index.GetDomainsDomain.new;
  final GetDomainsDomainArgs = module_index.GetDomainsDomain.new;
  final GetDomainsResult = module_index.GetDomainsResult.new;
  final GetDomainsResultArgs = module_index.GetDomainsResult.new;
  final GetGroupArgs = module_index.GetGroupArgs.new;
  final GetGroupDynamicMembership = module_index.GetGroupDynamicMembership.new;
  final GetGroupDynamicMembershipArgs =
      module_index.GetGroupDynamicMembership.new;
  final GetGroupResult = module_index.GetGroupResult.new;
  final GetGroupResultArgs = module_index.GetGroupResult.new;
  final GetGroupRoleManagementPolicyArgs =
      module_index.GetGroupRoleManagementPolicyArgs.new;
  final GetGroupRoleManagementPolicyResult =
      module_index.GetGroupRoleManagementPolicyResult.new;
  final GetGroupRoleManagementPolicyResultArgs =
      module_index.GetGroupRoleManagementPolicyResult.new;
  final GetGroupsArgs = module_index.GetGroupsArgs.new;
  final GetGroupsGroup = module_index.GetGroupsGroup.new;
  final GetGroupsGroupArgs = module_index.GetGroupsGroup.new;
  final GetGroupsResult = module_index.GetGroupsResult.new;
  final GetGroupsResultArgs = module_index.GetGroupsResult.new;
  final GetNamedLocationArgs = module_index.GetNamedLocationArgs.new;
  final GetNamedLocationCountry = module_index.GetNamedLocationCountry.new;
  final GetNamedLocationCountryArgs = module_index.GetNamedLocationCountry.new;
  final GetNamedLocationIp = module_index.GetNamedLocationIp.new;
  final GetNamedLocationIpArgs = module_index.GetNamedLocationIp.new;
  final GetNamedLocationResult = module_index.GetNamedLocationResult.new;
  final GetNamedLocationResultArgs = module_index.GetNamedLocationResult.new;
  final GetServicePrincipalAppRole =
      module_index.GetServicePrincipalAppRole.new;
  final GetServicePrincipalAppRoleArgs =
      module_index.GetServicePrincipalAppRole.new;
  final GetServicePrincipalArgs = module_index.GetServicePrincipalArgs.new;
  final GetServicePrincipalFeature =
      module_index.GetServicePrincipalFeature.new;
  final GetServicePrincipalFeatureArgs =
      module_index.GetServicePrincipalFeature.new;
  final GetServicePrincipalFeatureTag =
      module_index.GetServicePrincipalFeatureTag.new;
  final GetServicePrincipalFeatureTagArgs =
      module_index.GetServicePrincipalFeatureTag.new;
  final GetServicePrincipalOauth2PermissionScope =
      module_index.GetServicePrincipalOauth2PermissionScope.new;
  final GetServicePrincipalOauth2PermissionScopeArgs =
      module_index.GetServicePrincipalOauth2PermissionScope.new;
  final GetServicePrincipalResult = module_index.GetServicePrincipalResult.new;
  final GetServicePrincipalResultArgs =
      module_index.GetServicePrincipalResult.new;
  final GetServicePrincipalSamlSingleSignOn =
      module_index.GetServicePrincipalSamlSingleSignOn.new;
  final GetServicePrincipalSamlSingleSignOnArgs =
      module_index.GetServicePrincipalSamlSingleSignOn.new;
  final GetServicePrincipalsArgs = module_index.GetServicePrincipalsArgs.new;
  final GetServicePrincipalsResult =
      module_index.GetServicePrincipalsResult.new;
  final GetServicePrincipalsResultArgs =
      module_index.GetServicePrincipalsResult.new;
  final GetServicePrincipalsServicePrincipal =
      module_index.GetServicePrincipalsServicePrincipal.new;
  final GetServicePrincipalsServicePrincipalArgs =
      module_index.GetServicePrincipalsServicePrincipal.new;
  final GetUserArgs = module_index.GetUserArgs.new;
  final GetUserResult = module_index.GetUserResult.new;
  final GetUserResultArgs = module_index.GetUserResult.new;
  final GetUsersArgs = module_index.GetUsersArgs.new;
  final GetUsersResult = module_index.GetUsersResult.new;
  final GetUsersResultArgs = module_index.GetUsersResult.new;
  final GetUsersUser = module_index.GetUsersUser.new;
  final GetUsersUserArgs = module_index.GetUsersUser.new;
  final Group = module_index.Group.new;
  final GroupArgs = module_index.GroupArgs.new;
  final GroupDynamicMembership = module_index.GroupDynamicMembership.new;
  final GroupDynamicMembershipArgs = module_index.GroupDynamicMembership.new;
  final GroupLicense = module_index.GroupLicense.new;
  final GroupLicenseArgs = module_index.GroupLicenseArgs.new;
  final GroupLicenseState = module_index.GroupLicenseState.new;
  final GroupLicenseStateArgs = module_index.GroupLicenseState.new;
  final GroupMember = module_index.GroupMember.new;
  final GroupMemberArgs = module_index.GroupMemberArgs.new;
  final GroupMemberState = module_index.GroupMemberState.new;
  final GroupMemberStateArgs = module_index.GroupMemberState.new;
  final GroupRoleManagementPolicy = module_index.GroupRoleManagementPolicy.new;
  final GroupRoleManagementPolicyActivationRules =
      module_index.GroupRoleManagementPolicyActivationRules.new;
  final GroupRoleManagementPolicyActivationRulesApprovalStage =
      module_index.GroupRoleManagementPolicyActivationRulesApprovalStage.new;
  final GroupRoleManagementPolicyActivationRulesApprovalStageArgs =
      module_index.GroupRoleManagementPolicyActivationRulesApprovalStage.new;
  final GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApprover =
      module_index
          .GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApprover
          .new;
  final GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApproverArgs =
      module_index
          .GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApprover
          .new;
  final GroupRoleManagementPolicyActivationRulesArgs =
      module_index.GroupRoleManagementPolicyActivationRules.new;
  final GroupRoleManagementPolicyActiveAssignmentRules =
      module_index.GroupRoleManagementPolicyActiveAssignmentRules.new;
  final GroupRoleManagementPolicyActiveAssignmentRulesArgs =
      module_index.GroupRoleManagementPolicyActiveAssignmentRules.new;
  final GroupRoleManagementPolicyArgs =
      module_index.GroupRoleManagementPolicyArgs.new;
  final GroupRoleManagementPolicyEligibleAssignmentRules =
      module_index.GroupRoleManagementPolicyEligibleAssignmentRules.new;
  final GroupRoleManagementPolicyEligibleAssignmentRulesArgs =
      module_index.GroupRoleManagementPolicyEligibleAssignmentRules.new;
  final GroupRoleManagementPolicyNotificationRules =
      module_index.GroupRoleManagementPolicyNotificationRules.new;
  final GroupRoleManagementPolicyNotificationRulesActiveAssignments =
      module_index
          .GroupRoleManagementPolicyNotificationRulesActiveAssignments
          .new;
  final GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesActiveAssignmentsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesActiveAssignments
          .new;
  final GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesArgs =
      module_index.GroupRoleManagementPolicyNotificationRules.new;
  final GroupRoleManagementPolicyNotificationRulesEligibleActivations =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleActivations
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleActivationsAdminNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleActivationsApproverNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleActivationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleActivations
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleAssignments =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleAssignments
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleAssignments
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications
          .new;
  final GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotificationsArgs =
      module_index
          .GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications
          .new;
  final GroupRoleManagementPolicyState =
      module_index.GroupRoleManagementPolicyState.new;
  final GroupRoleManagementPolicyStateArgs =
      module_index.GroupRoleManagementPolicyState.new;
  final GroupState = module_index.GroupState.new;
  final GroupStateArgs = module_index.GroupState.new;
  final GroupWithoutMembers = module_index.GroupWithoutMembers.new;
  final GroupWithoutMembersArgs = module_index.GroupWithoutMembersArgs.new;
  final GroupWithoutMembersDynamicMembership =
      module_index.GroupWithoutMembersDynamicMembership.new;
  final GroupWithoutMembersDynamicMembershipArgs =
      module_index.GroupWithoutMembersDynamicMembership.new;
  final GroupWithoutMembersState = module_index.GroupWithoutMembersState.new;
  final GroupWithoutMembersStateArgs =
      module_index.GroupWithoutMembersState.new;
  final Invitation = module_index.Invitation.new;
  final InvitationArgs = module_index.InvitationArgs.new;
  final InvitationMessage = module_index.InvitationMessage.new;
  final InvitationMessageArgs = module_index.InvitationMessage.new;
  final InvitationState = module_index.InvitationState.new;
  final InvitationStateArgs = module_index.InvitationState.new;
  final NamedLocation = module_index.NamedLocation.new;
  final NamedLocationArgs = module_index.NamedLocationArgs.new;
  final NamedLocationCountry = module_index.NamedLocationCountry.new;
  final NamedLocationCountryArgs = module_index.NamedLocationCountry.new;
  final NamedLocationIp = module_index.NamedLocationIp.new;
  final NamedLocationIpArgs = module_index.NamedLocationIp.new;
  final NamedLocationState = module_index.NamedLocationState.new;
  final NamedLocationStateArgs = module_index.NamedLocationState.new;
  final PrivilegedAccessGroupAssignmentSchedule =
      module_index.PrivilegedAccessGroupAssignmentSchedule.new;
  final PrivilegedAccessGroupAssignmentScheduleArgs =
      module_index.PrivilegedAccessGroupAssignmentScheduleArgs.new;
  final PrivilegedAccessGroupAssignmentScheduleState =
      module_index.PrivilegedAccessGroupAssignmentScheduleState.new;
  final PrivilegedAccessGroupAssignmentScheduleStateArgs =
      module_index.PrivilegedAccessGroupAssignmentScheduleState.new;
  final PrivilegedAccessGroupEligibilitySchedule =
      module_index.PrivilegedAccessGroupEligibilitySchedule.new;
  final PrivilegedAccessGroupEligibilityScheduleArgs =
      module_index.PrivilegedAccessGroupEligibilityScheduleArgs.new;
  final PrivilegedAccessGroupEligibilityScheduleState =
      module_index.PrivilegedAccessGroupEligibilityScheduleState.new;
  final PrivilegedAccessGroupEligibilityScheduleStateArgs =
      module_index.PrivilegedAccessGroupEligibilityScheduleState.new;
  final ServicePrincipal = module_index.ServicePrincipal.new;
  final ServicePrincipalAppRole = module_index.ServicePrincipalAppRole.new;
  final ServicePrincipalAppRoleArgs = module_index.ServicePrincipalAppRole.new;
  final ServicePrincipalArgs = module_index.ServicePrincipalArgs.new;
  final ServicePrincipalCertificate =
      module_index.ServicePrincipalCertificate.new;
  final ServicePrincipalCertificateArgs =
      module_index.ServicePrincipalCertificateArgs.new;
  final ServicePrincipalCertificateState =
      module_index.ServicePrincipalCertificateState.new;
  final ServicePrincipalCertificateStateArgs =
      module_index.ServicePrincipalCertificateState.new;
  final ServicePrincipalClaimsMappingPolicyAssignment =
      module_index.ServicePrincipalClaimsMappingPolicyAssignment.new;
  final ServicePrincipalClaimsMappingPolicyAssignmentArgs =
      module_index.ServicePrincipalClaimsMappingPolicyAssignmentArgs.new;
  final ServicePrincipalClaimsMappingPolicyAssignmentState =
      module_index.ServicePrincipalClaimsMappingPolicyAssignmentState.new;
  final ServicePrincipalClaimsMappingPolicyAssignmentStateArgs =
      module_index.ServicePrincipalClaimsMappingPolicyAssignmentState.new;
  final ServicePrincipalDelegatedPermissionGrant =
      module_index.ServicePrincipalDelegatedPermissionGrant.new;
  final ServicePrincipalDelegatedPermissionGrantArgs =
      module_index.ServicePrincipalDelegatedPermissionGrantArgs.new;
  final ServicePrincipalDelegatedPermissionGrantState =
      module_index.ServicePrincipalDelegatedPermissionGrantState.new;
  final ServicePrincipalDelegatedPermissionGrantStateArgs =
      module_index.ServicePrincipalDelegatedPermissionGrantState.new;
  final ServicePrincipalFeature = module_index.ServicePrincipalFeature.new;
  final ServicePrincipalFeatureArgs = module_index.ServicePrincipalFeature.new;
  final ServicePrincipalFeatureTag =
      module_index.ServicePrincipalFeatureTag.new;
  final ServicePrincipalFeatureTagArgs =
      module_index.ServicePrincipalFeatureTag.new;
  final ServicePrincipalOauth2PermissionScope =
      module_index.ServicePrincipalOauth2PermissionScope.new;
  final ServicePrincipalOauth2PermissionScopeArgs =
      module_index.ServicePrincipalOauth2PermissionScope.new;
  final ServicePrincipalPassword = module_index.ServicePrincipalPassword.new;
  final ServicePrincipalPasswordArgs =
      module_index.ServicePrincipalPasswordArgs.new;
  final ServicePrincipalPasswordState =
      module_index.ServicePrincipalPasswordState.new;
  final ServicePrincipalPasswordStateArgs =
      module_index.ServicePrincipalPasswordState.new;
  final ServicePrincipalSamlSingleSignOn =
      module_index.ServicePrincipalSamlSingleSignOn.new;
  final ServicePrincipalSamlSingleSignOnArgs =
      module_index.ServicePrincipalSamlSingleSignOn.new;
  final ServicePrincipalState = module_index.ServicePrincipalState.new;
  final ServicePrincipalStateArgs = module_index.ServicePrincipalState.new;
  final ServicePrincipalTokenSigningCertificate =
      module_index.ServicePrincipalTokenSigningCertificate.new;
  final ServicePrincipalTokenSigningCertificateArgs =
      module_index.ServicePrincipalTokenSigningCertificateArgs.new;
  final ServicePrincipalTokenSigningCertificateState =
      module_index.ServicePrincipalTokenSigningCertificateState.new;
  final ServicePrincipalTokenSigningCertificateStateArgs =
      module_index.ServicePrincipalTokenSigningCertificateState.new;
  final SynchronizationJob = module_index.SynchronizationJob.new;
  final SynchronizationJobArgs = module_index.SynchronizationJobArgs.new;
  final SynchronizationJobProvisionOnDemand =
      module_index.SynchronizationJobProvisionOnDemand.new;
  final SynchronizationJobProvisionOnDemandArgs =
      module_index.SynchronizationJobProvisionOnDemandArgs.new;
  final SynchronizationJobProvisionOnDemandParameter =
      module_index.SynchronizationJobProvisionOnDemandParameter.new;
  final SynchronizationJobProvisionOnDemandParameterArgs =
      module_index.SynchronizationJobProvisionOnDemandParameter.new;
  final SynchronizationJobProvisionOnDemandParameterSubject =
      module_index.SynchronizationJobProvisionOnDemandParameterSubject.new;
  final SynchronizationJobProvisionOnDemandParameterSubjectArgs =
      module_index.SynchronizationJobProvisionOnDemandParameterSubject.new;
  final SynchronizationJobProvisionOnDemandState =
      module_index.SynchronizationJobProvisionOnDemandState.new;
  final SynchronizationJobProvisionOnDemandStateArgs =
      module_index.SynchronizationJobProvisionOnDemandState.new;
  final SynchronizationJobSchedule =
      module_index.SynchronizationJobSchedule.new;
  final SynchronizationJobScheduleArgs =
      module_index.SynchronizationJobSchedule.new;
  final SynchronizationJobState = module_index.SynchronizationJobState.new;
  final SynchronizationJobStateArgs = module_index.SynchronizationJobState.new;
  final SynchronizationSecret = module_index.SynchronizationSecret.new;
  final SynchronizationSecretArgs = module_index.SynchronizationSecretArgs.new;
  final SynchronizationSecretCredential =
      module_index.SynchronizationSecretCredential.new;
  final SynchronizationSecretCredentialArgs =
      module_index.SynchronizationSecretCredential.new;
  final SynchronizationSecretState =
      module_index.SynchronizationSecretState.new;
  final SynchronizationSecretStateArgs =
      module_index.SynchronizationSecretState.new;
  final User = module_index.User.new;
  final UserArgs = module_index.UserArgs.new;
  final UserFlowAttribute = module_index.UserFlowAttribute.new;
  final UserFlowAttributeArgs = module_index.UserFlowAttributeArgs.new;
  final UserFlowAttributeState = module_index.UserFlowAttributeState.new;
  final UserFlowAttributeStateArgs = module_index.UserFlowAttributeState.new;
  final UserLicense = module_index.UserLicense.new;
  final UserLicenseArgs = module_index.UserLicenseArgs.new;
  final UserLicenseState = module_index.UserLicenseState.new;
  final UserLicenseStateArgs = module_index.UserLicenseState.new;
  final UserState = module_index.UserState.new;
  final UserStateArgs = module_index.UserState.new;
  final getAccessPackage = module_index.getAccessPackage;
  final getAccessPackageCatalog = module_index.getAccessPackageCatalog;
  final getAccessPackageCatalogOutput =
      module_index.getAccessPackageCatalogOutput;
  final getAccessPackageCatalogRole = module_index.getAccessPackageCatalogRole;
  final getAccessPackageCatalogRoleOutput =
      module_index.getAccessPackageCatalogRoleOutput;
  final getAccessPackageOutput = module_index.getAccessPackageOutput;
  final getAdministrativeUnit = module_index.getAdministrativeUnit;
  final getAdministrativeUnitOutput = module_index.getAdministrativeUnitOutput;
  final getApplication = module_index.getApplication;
  final getApplicationOutput = module_index.getApplicationOutput;
  final getApplicationPublishedAppIds =
      module_index.getApplicationPublishedAppIds;
  final getApplicationPublishedAppIdsOutput =
      module_index.getApplicationPublishedAppIdsOutput;
  final getApplicationTemplate = module_index.getApplicationTemplate;
  final getApplicationTemplateOutput =
      module_index.getApplicationTemplateOutput;
  final getAuthenticationStrengthPolicy =
      module_index.getAuthenticationStrengthPolicy;
  final getAuthenticationStrengthPolicyOutput =
      module_index.getAuthenticationStrengthPolicyOutput;
  final getClientConfig = module_index.getClientConfig;
  final getClientConfigOutput = module_index.getClientConfigOutput;
  final getDirectoryObject = module_index.getDirectoryObject;
  final getDirectoryObjectOutput = module_index.getDirectoryObjectOutput;
  final getDirectoryRoleTemplates = module_index.getDirectoryRoleTemplates;
  final getDirectoryRoleTemplatesOutput =
      module_index.getDirectoryRoleTemplatesOutput;
  final getDirectoryRoles = module_index.getDirectoryRoles;
  final getDirectoryRolesOutput = module_index.getDirectoryRolesOutput;
  final getDomains = module_index.getDomains;
  final getDomainsOutput = module_index.getDomainsOutput;
  final getGroup = module_index.getGroup;
  final getGroupOutput = module_index.getGroupOutput;
  final getGroupRoleManagementPolicy =
      module_index.getGroupRoleManagementPolicy;
  final getGroupRoleManagementPolicyOutput =
      module_index.getGroupRoleManagementPolicyOutput;
  final getGroups = module_index.getGroups;
  final getGroupsOutput = module_index.getGroupsOutput;
  final getNamedLocation = module_index.getNamedLocation;
  final getNamedLocationOutput = module_index.getNamedLocationOutput;
  final getServicePrincipal = module_index.getServicePrincipal;
  final getServicePrincipalOutput = module_index.getServicePrincipalOutput;
  final getServicePrincipals = module_index.getServicePrincipals;
  final getServicePrincipalsOutput = module_index.getServicePrincipalsOutput;
  final getUser = module_index.getUser;
  final getUserOutput = module_index.getUserOutput;
  final getUsers = module_index.getUsers;
  final getUsersOutput = module_index.getUsersOutput;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Azuread = module_providers.ProviderProvider.new;
  final AzureadArgs = module_providers.ProviderArgs.new;
  final ProviderArgs = module_providers.ProviderArgs.new;
  final ProviderTerraformConfigResult =
      module_providers.ProviderTerraformConfigResult.new;
  final ProviderTerraformConfigResultArgs =
      module_providers.ProviderTerraformConfigResult.new;
  final TerraformConfigArgs = module_providers.TerraformConfigArgs.new;
  final TerraformConfigResult = module_providers.TerraformConfigResult.new;
  final TerraformConfigResultArgs = module_providers.TerraformConfigResult.new;
  final terraformConfig = module_providers.terraformConfig;
  final terraformConfigOutput = module_providers.terraformConfigOutput;
}
