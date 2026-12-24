// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_hcloud/index.dart' as module_index;
import 'package:pulumi_hcloud/providers.dart' as module_providers;

final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final Certificate = module_index.Certificate.new;
  final CertificateArgs = module_index.CertificateArgs.new;
  final CertificateState = module_index.CertificateState.new;
  final CertificateStateArgs = module_index.CertificateState.new;
  final Firewall = module_index.Firewall.new;
  final FirewallApplyTo = module_index.FirewallApplyTo.new;
  final FirewallApplyToArgs = module_index.FirewallApplyTo.new;
  final FirewallArgs = module_index.FirewallArgs.new;
  final FirewallAttachment = module_index.FirewallAttachment.new;
  final FirewallAttachmentArgs = module_index.FirewallAttachmentArgs.new;
  final FirewallAttachmentState = module_index.FirewallAttachmentState.new;
  final FirewallAttachmentStateArgs = module_index.FirewallAttachmentState.new;
  final FirewallRule = module_index.FirewallRule.new;
  final FirewallRuleArgs = module_index.FirewallRule.new;
  final FirewallState = module_index.FirewallState.new;
  final FirewallStateArgs = module_index.FirewallState.new;
  final FloatingIp = module_index.FloatingIp.new;
  final FloatingIpArgs = module_index.FloatingIpArgs.new;
  final FloatingIpAssignment = module_index.FloatingIpAssignment.new;
  final FloatingIpAssignmentArgs = module_index.FloatingIpAssignmentArgs.new;
  final FloatingIpAssignmentState = module_index.FloatingIpAssignmentState.new;
  final FloatingIpAssignmentStateArgs =
      module_index.FloatingIpAssignmentState.new;
  final FloatingIpState = module_index.FloatingIpState.new;
  final FloatingIpStateArgs = module_index.FloatingIpState.new;
  final GetCertificateArgs = module_index.GetCertificateArgs.new;
  final GetCertificateResult = module_index.GetCertificateResult.new;
  final GetCertificateResultArgs = module_index.GetCertificateResult.new;
  final GetCertificatesArgs = module_index.GetCertificatesArgs.new;
  final GetCertificatesCertificate =
      module_index.GetCertificatesCertificate.new;
  final GetCertificatesCertificateArgs =
      module_index.GetCertificatesCertificate.new;
  final GetCertificatesResult = module_index.GetCertificatesResult.new;
  final GetCertificatesResultArgs = module_index.GetCertificatesResult.new;
  final GetDatacenterArgs = module_index.GetDatacenterArgs.new;
  final GetDatacenterResult = module_index.GetDatacenterResult.new;
  final GetDatacenterResultArgs = module_index.GetDatacenterResult.new;
  final GetDatacentersDatacenter = module_index.GetDatacentersDatacenter.new;
  final GetDatacentersDatacenterArgs =
      module_index.GetDatacentersDatacenter.new;
  final GetDatacentersResult = module_index.GetDatacentersResult.new;
  final GetDatacentersResultArgs = module_index.GetDatacentersResult.new;
  final GetFirewallApplyTo = module_index.GetFirewallApplyTo.new;
  final GetFirewallApplyToArgs = module_index.GetFirewallApplyTo.new;
  final GetFirewallArgs = module_index.GetFirewallArgs.new;
  final GetFirewallResult = module_index.GetFirewallResult.new;
  final GetFirewallResultArgs = module_index.GetFirewallResult.new;
  final GetFirewallRule = module_index.GetFirewallRule.new;
  final GetFirewallRuleArgs = module_index.GetFirewallRule.new;
  final GetFirewallsArgs = module_index.GetFirewallsArgs.new;
  final GetFirewallsFirewall = module_index.GetFirewallsFirewall.new;
  final GetFirewallsFirewallApplyTo =
      module_index.GetFirewallsFirewallApplyTo.new;
  final GetFirewallsFirewallApplyToArgs =
      module_index.GetFirewallsFirewallApplyTo.new;
  final GetFirewallsFirewallArgs = module_index.GetFirewallsFirewall.new;
  final GetFirewallsFirewallRule = module_index.GetFirewallsFirewallRule.new;
  final GetFirewallsFirewallRuleArgs =
      module_index.GetFirewallsFirewallRule.new;
  final GetFirewallsResult = module_index.GetFirewallsResult.new;
  final GetFirewallsResultArgs = module_index.GetFirewallsResult.new;
  final GetFloatingIpArgs = module_index.GetFloatingIpArgs.new;
  final GetFloatingIpResult = module_index.GetFloatingIpResult.new;
  final GetFloatingIpResultArgs = module_index.GetFloatingIpResult.new;
  final GetFloatingIpsArgs = module_index.GetFloatingIpsArgs.new;
  final GetFloatingIpsFloatingIp = module_index.GetFloatingIpsFloatingIp.new;
  final GetFloatingIpsFloatingIpArgs =
      module_index.GetFloatingIpsFloatingIp.new;
  final GetFloatingIpsResult = module_index.GetFloatingIpsResult.new;
  final GetFloatingIpsResultArgs = module_index.GetFloatingIpsResult.new;
  final GetImageArgs = module_index.GetImageArgs.new;
  final GetImageResult = module_index.GetImageResult.new;
  final GetImageResultArgs = module_index.GetImageResult.new;
  final GetImagesArgs = module_index.GetImagesArgs.new;
  final GetImagesImage = module_index.GetImagesImage.new;
  final GetImagesImageArgs = module_index.GetImagesImage.new;
  final GetImagesResult = module_index.GetImagesResult.new;
  final GetImagesResultArgs = module_index.GetImagesResult.new;
  final GetInferenceModelArgs = module_index.GetInferenceModelArgs.new;
  final GetInferenceModelResult = module_index.GetInferenceModelResult.new;
  final GetInferenceModelResultArgs = module_index.GetInferenceModelResult.new;
  final GetInferenceModelsInferenceModel =
      module_index.GetInferenceModelsInferenceModel.new;
  final GetInferenceModelsInferenceModelArgs =
      module_index.GetInferenceModelsInferenceModel.new;
  final GetInferenceModelsResult = module_index.GetInferenceModelsResult.new;
  final GetInferenceModelsResultArgs =
      module_index.GetInferenceModelsResult.new;
  final GetInferenceTokenArgs = module_index.GetInferenceTokenArgs.new;
  final GetInferenceTokenCostCap = module_index.GetInferenceTokenCostCap.new;
  final GetInferenceTokenCostCapArgs =
      module_index.GetInferenceTokenCostCap.new;
  final GetInferenceTokenResult = module_index.GetInferenceTokenResult.new;
  final GetInferenceTokenResultArgs = module_index.GetInferenceTokenResult.new;
  final GetInferenceTokenTypeArgs = module_index.GetInferenceTokenTypeArgs.new;
  final GetInferenceTokenTypeResult =
      module_index.GetInferenceTokenTypeResult.new;
  final GetInferenceTokenTypeResultArgs =
      module_index.GetInferenceTokenTypeResult.new;
  final GetInferenceTokenTypesInferenceTokenType =
      module_index.GetInferenceTokenTypesInferenceTokenType.new;
  final GetInferenceTokenTypesInferenceTokenTypeArgs =
      module_index.GetInferenceTokenTypesInferenceTokenType.new;
  final GetInferenceTokenTypesResult =
      module_index.GetInferenceTokenTypesResult.new;
  final GetInferenceTokenTypesResultArgs =
      module_index.GetInferenceTokenTypesResult.new;
  final GetInferenceTokensArgs = module_index.GetInferenceTokensArgs.new;
  final GetInferenceTokensInferenceToken =
      module_index.GetInferenceTokensInferenceToken.new;
  final GetInferenceTokensInferenceTokenArgs =
      module_index.GetInferenceTokensInferenceToken.new;
  final GetInferenceTokensInferenceTokenCostCap =
      module_index.GetInferenceTokensInferenceTokenCostCap.new;
  final GetInferenceTokensInferenceTokenCostCapArgs =
      module_index.GetInferenceTokensInferenceTokenCostCap.new;
  final GetInferenceTokensResult = module_index.GetInferenceTokensResult.new;
  final GetInferenceTokensResultArgs =
      module_index.GetInferenceTokensResult.new;
  final GetLoadBalancerAlgorithm = module_index.GetLoadBalancerAlgorithm.new;
  final GetLoadBalancerAlgorithmArgs =
      module_index.GetLoadBalancerAlgorithm.new;
  final GetLoadBalancerArgs = module_index.GetLoadBalancerArgs.new;
  final GetLoadBalancerResult = module_index.GetLoadBalancerResult.new;
  final GetLoadBalancerResultArgs = module_index.GetLoadBalancerResult.new;
  final GetLoadBalancerService = module_index.GetLoadBalancerService.new;
  final GetLoadBalancerServiceArgs = module_index.GetLoadBalancerService.new;
  final GetLoadBalancerServiceHealthCheck =
      module_index.GetLoadBalancerServiceHealthCheck.new;
  final GetLoadBalancerServiceHealthCheckArgs =
      module_index.GetLoadBalancerServiceHealthCheck.new;
  final GetLoadBalancerServiceHealthCheckHttp =
      module_index.GetLoadBalancerServiceHealthCheckHttp.new;
  final GetLoadBalancerServiceHealthCheckHttpArgs =
      module_index.GetLoadBalancerServiceHealthCheckHttp.new;
  final GetLoadBalancerServiceHttp =
      module_index.GetLoadBalancerServiceHttp.new;
  final GetLoadBalancerServiceHttpArgs =
      module_index.GetLoadBalancerServiceHttp.new;
  final GetLoadBalancerTarget = module_index.GetLoadBalancerTarget.new;
  final GetLoadBalancerTargetArgs = module_index.GetLoadBalancerTarget.new;
  final GetLoadBalancerTypeArgs = module_index.GetLoadBalancerTypeArgs.new;
  final GetLoadBalancerTypeResult = module_index.GetLoadBalancerTypeResult.new;
  final GetLoadBalancerTypeResultArgs =
      module_index.GetLoadBalancerTypeResult.new;
  final GetLoadBalancerTypesLoadBalancerType =
      module_index.GetLoadBalancerTypesLoadBalancerType.new;
  final GetLoadBalancerTypesLoadBalancerTypeArgs =
      module_index.GetLoadBalancerTypesLoadBalancerType.new;
  final GetLoadBalancerTypesResult =
      module_index.GetLoadBalancerTypesResult.new;
  final GetLoadBalancerTypesResultArgs =
      module_index.GetLoadBalancerTypesResult.new;
  final GetLoadBalancersArgs = module_index.GetLoadBalancersArgs.new;
  final GetLoadBalancersLoadBalancer =
      module_index.GetLoadBalancersLoadBalancer.new;
  final GetLoadBalancersLoadBalancerAlgorithm =
      module_index.GetLoadBalancersLoadBalancerAlgorithm.new;
  final GetLoadBalancersLoadBalancerAlgorithmArgs =
      module_index.GetLoadBalancersLoadBalancerAlgorithm.new;
  final GetLoadBalancersLoadBalancerArgs =
      module_index.GetLoadBalancersLoadBalancer.new;
  final GetLoadBalancersLoadBalancerService =
      module_index.GetLoadBalancersLoadBalancerService.new;
  final GetLoadBalancersLoadBalancerServiceArgs =
      module_index.GetLoadBalancersLoadBalancerService.new;
  final GetLoadBalancersLoadBalancerServiceHealthCheck =
      module_index.GetLoadBalancersLoadBalancerServiceHealthCheck.new;
  final GetLoadBalancersLoadBalancerServiceHealthCheckArgs =
      module_index.GetLoadBalancersLoadBalancerServiceHealthCheck.new;
  final GetLoadBalancersLoadBalancerServiceHealthCheckHttp =
      module_index.GetLoadBalancersLoadBalancerServiceHealthCheckHttp.new;
  final GetLoadBalancersLoadBalancerServiceHealthCheckHttpArgs =
      module_index.GetLoadBalancersLoadBalancerServiceHealthCheckHttp.new;
  final GetLoadBalancersLoadBalancerServiceHttp =
      module_index.GetLoadBalancersLoadBalancerServiceHttp.new;
  final GetLoadBalancersLoadBalancerServiceHttpArgs =
      module_index.GetLoadBalancersLoadBalancerServiceHttp.new;
  final GetLoadBalancersLoadBalancerTarget =
      module_index.GetLoadBalancersLoadBalancerTarget.new;
  final GetLoadBalancersLoadBalancerTargetArgs =
      module_index.GetLoadBalancersLoadBalancerTarget.new;
  final GetLoadBalancersResult = module_index.GetLoadBalancersResult.new;
  final GetLoadBalancersResultArgs = module_index.GetLoadBalancersResult.new;
  final GetLocationArgs = module_index.GetLocationArgs.new;
  final GetLocationResult = module_index.GetLocationResult.new;
  final GetLocationResultArgs = module_index.GetLocationResult.new;
  final GetLocationsLocation = module_index.GetLocationsLocation.new;
  final GetLocationsLocationArgs = module_index.GetLocationsLocation.new;
  final GetLocationsResult = module_index.GetLocationsResult.new;
  final GetLocationsResultArgs = module_index.GetLocationsResult.new;
  final GetNetworkArgs = module_index.GetNetworkArgs.new;
  final GetNetworkMembersArgs = module_index.GetNetworkMembersArgs.new;
  final GetNetworkMembersMember = module_index.GetNetworkMembersMember.new;
  final GetNetworkMembersMemberArgs = module_index.GetNetworkMembersMember.new;
  final GetNetworkMembersResult = module_index.GetNetworkMembersResult.new;
  final GetNetworkMembersResultArgs = module_index.GetNetworkMembersResult.new;
  final GetNetworkResult = module_index.GetNetworkResult.new;
  final GetNetworkResultArgs = module_index.GetNetworkResult.new;
  final GetNetworksArgs = module_index.GetNetworksArgs.new;
  final GetNetworksNetwork = module_index.GetNetworksNetwork.new;
  final GetNetworksNetworkArgs = module_index.GetNetworksNetwork.new;
  final GetNetworksResult = module_index.GetNetworksResult.new;
  final GetNetworksResultArgs = module_index.GetNetworksResult.new;
  final GetPlacementGroupArgs = module_index.GetPlacementGroupArgs.new;
  final GetPlacementGroupResult = module_index.GetPlacementGroupResult.new;
  final GetPlacementGroupResultArgs = module_index.GetPlacementGroupResult.new;
  final GetPlacementGroupsArgs = module_index.GetPlacementGroupsArgs.new;
  final GetPlacementGroupsPlacementGroup =
      module_index.GetPlacementGroupsPlacementGroup.new;
  final GetPlacementGroupsPlacementGroupArgs =
      module_index.GetPlacementGroupsPlacementGroup.new;
  final GetPlacementGroupsResult = module_index.GetPlacementGroupsResult.new;
  final GetPlacementGroupsResultArgs =
      module_index.GetPlacementGroupsResult.new;
  final GetPrimaryIpArgs = module_index.GetPrimaryIpArgs.new;
  final GetPrimaryIpResult = module_index.GetPrimaryIpResult.new;
  final GetPrimaryIpResultArgs = module_index.GetPrimaryIpResult.new;
  final GetPrimaryIpsArgs = module_index.GetPrimaryIpsArgs.new;
  final GetPrimaryIpsPrimaryIp = module_index.GetPrimaryIpsPrimaryIp.new;
  final GetPrimaryIpsPrimaryIpArgs = module_index.GetPrimaryIpsPrimaryIp.new;
  final GetPrimaryIpsResult = module_index.GetPrimaryIpsResult.new;
  final GetPrimaryIpsResultArgs = module_index.GetPrimaryIpsResult.new;
  final GetServerArgs = module_index.GetServerArgs.new;
  final GetServerNetwork = module_index.GetServerNetwork.new;
  final GetServerNetworkArgs = module_index.GetServerNetwork.new;
  final GetServerResult = module_index.GetServerResult.new;
  final GetServerResultArgs = module_index.GetServerResult.new;
  final GetServerTypeArgs = module_index.GetServerTypeArgs.new;
  final GetServerTypeLocation = module_index.GetServerTypeLocation.new;
  final GetServerTypeLocationArgs = module_index.GetServerTypeLocation.new;
  final GetServerTypeResult = module_index.GetServerTypeResult.new;
  final GetServerTypeResultArgs = module_index.GetServerTypeResult.new;
  final GetServerTypesResult = module_index.GetServerTypesResult.new;
  final GetServerTypesResultArgs = module_index.GetServerTypesResult.new;
  final GetServerTypesServerType = module_index.GetServerTypesServerType.new;
  final GetServerTypesServerTypeArgs =
      module_index.GetServerTypesServerType.new;
  final GetServerTypesServerTypeLocation =
      module_index.GetServerTypesServerTypeLocation.new;
  final GetServerTypesServerTypeLocationArgs =
      module_index.GetServerTypesServerTypeLocation.new;
  final GetServersArgs = module_index.GetServersArgs.new;
  final GetServersResult = module_index.GetServersResult.new;
  final GetServersResultArgs = module_index.GetServersResult.new;
  final GetServersServer = module_index.GetServersServer.new;
  final GetServersServerArgs = module_index.GetServersServer.new;
  final GetServersServerNetwork = module_index.GetServersServerNetwork.new;
  final GetServersServerNetworkArgs = module_index.GetServersServerNetwork.new;
  final GetSshKeyArgs = module_index.GetSshKeyArgs.new;
  final GetSshKeyResult = module_index.GetSshKeyResult.new;
  final GetSshKeyResultArgs = module_index.GetSshKeyResult.new;
  final GetSshKeysArgs = module_index.GetSshKeysArgs.new;
  final GetSshKeysResult = module_index.GetSshKeysResult.new;
  final GetSshKeysResultArgs = module_index.GetSshKeysResult.new;
  final GetSshKeysSshKey = module_index.GetSshKeysSshKey.new;
  final GetSshKeysSshKeyArgs = module_index.GetSshKeysSshKey.new;
  final GetStorageBoxAccessSettings =
      module_index.GetStorageBoxAccessSettings.new;
  final GetStorageBoxAccessSettingsArgs =
      module_index.GetStorageBoxAccessSettings.new;
  final GetStorageBoxArgs = module_index.GetStorageBoxArgs.new;
  final GetStorageBoxResult = module_index.GetStorageBoxResult.new;
  final GetStorageBoxResultArgs = module_index.GetStorageBoxResult.new;
  final GetStorageBoxSnapshotArgs = module_index.GetStorageBoxSnapshotArgs.new;
  final GetStorageBoxSnapshotPlan = module_index.GetStorageBoxSnapshotPlan.new;
  final GetStorageBoxSnapshotPlanArgs =
      module_index.GetStorageBoxSnapshotPlan.new;
  final GetStorageBoxSnapshotResult =
      module_index.GetStorageBoxSnapshotResult.new;
  final GetStorageBoxSnapshotResultArgs =
      module_index.GetStorageBoxSnapshotResult.new;
  final GetStorageBoxSnapshotStats =
      module_index.GetStorageBoxSnapshotStats.new;
  final GetStorageBoxSnapshotStatsArgs =
      module_index.GetStorageBoxSnapshotStats.new;
  final GetStorageBoxSnapshotsArgs =
      module_index.GetStorageBoxSnapshotsArgs.new;
  final GetStorageBoxSnapshotsResult =
      module_index.GetStorageBoxSnapshotsResult.new;
  final GetStorageBoxSnapshotsResultArgs =
      module_index.GetStorageBoxSnapshotsResult.new;
  final GetStorageBoxSnapshotsSnapshot =
      module_index.GetStorageBoxSnapshotsSnapshot.new;
  final GetStorageBoxSnapshotsSnapshotArgs =
      module_index.GetStorageBoxSnapshotsSnapshot.new;
  final GetStorageBoxSnapshotsSnapshotStats =
      module_index.GetStorageBoxSnapshotsSnapshotStats.new;
  final GetStorageBoxSnapshotsSnapshotStatsArgs =
      module_index.GetStorageBoxSnapshotsSnapshotStats.new;
  final GetStorageBoxSubaccountAccessSettings =
      module_index.GetStorageBoxSubaccountAccessSettings.new;
  final GetStorageBoxSubaccountAccessSettingsArgs =
      module_index.GetStorageBoxSubaccountAccessSettings.new;
  final GetStorageBoxSubaccountArgs =
      module_index.GetStorageBoxSubaccountArgs.new;
  final GetStorageBoxSubaccountResult =
      module_index.GetStorageBoxSubaccountResult.new;
  final GetStorageBoxSubaccountResultArgs =
      module_index.GetStorageBoxSubaccountResult.new;
  final GetStorageBoxSubaccountsArgs =
      module_index.GetStorageBoxSubaccountsArgs.new;
  final GetStorageBoxSubaccountsResult =
      module_index.GetStorageBoxSubaccountsResult.new;
  final GetStorageBoxSubaccountsResultArgs =
      module_index.GetStorageBoxSubaccountsResult.new;
  final GetStorageBoxSubaccountsSubaccount =
      module_index.GetStorageBoxSubaccountsSubaccount.new;
  final GetStorageBoxSubaccountsSubaccountAccessSettings =
      module_index.GetStorageBoxSubaccountsSubaccountAccessSettings.new;
  final GetStorageBoxSubaccountsSubaccountAccessSettingsArgs =
      module_index.GetStorageBoxSubaccountsSubaccountAccessSettings.new;
  final GetStorageBoxSubaccountsSubaccountArgs =
      module_index.GetStorageBoxSubaccountsSubaccount.new;
  final GetStorageBoxTypeArgs = module_index.GetStorageBoxTypeArgs.new;
  final GetStorageBoxTypeResult = module_index.GetStorageBoxTypeResult.new;
  final GetStorageBoxTypeResultArgs = module_index.GetStorageBoxTypeResult.new;
  final GetStorageBoxTypesResult = module_index.GetStorageBoxTypesResult.new;
  final GetStorageBoxTypesResultArgs =
      module_index.GetStorageBoxTypesResult.new;
  final GetStorageBoxTypesStorageBoxType =
      module_index.GetStorageBoxTypesStorageBoxType.new;
  final GetStorageBoxTypesStorageBoxTypeArgs =
      module_index.GetStorageBoxTypesStorageBoxType.new;
  final GetStorageBoxesArgs = module_index.GetStorageBoxesArgs.new;
  final GetStorageBoxesResult = module_index.GetStorageBoxesResult.new;
  final GetStorageBoxesResultArgs = module_index.GetStorageBoxesResult.new;
  final GetStorageBoxesStorageBox = module_index.GetStorageBoxesStorageBox.new;
  final GetStorageBoxesStorageBoxAccessSettings =
      module_index.GetStorageBoxesStorageBoxAccessSettings.new;
  final GetStorageBoxesStorageBoxAccessSettingsArgs =
      module_index.GetStorageBoxesStorageBoxAccessSettings.new;
  final GetStorageBoxesStorageBoxArgs =
      module_index.GetStorageBoxesStorageBox.new;
  final GetStorageBoxesStorageBoxSnapshotPlan =
      module_index.GetStorageBoxesStorageBoxSnapshotPlan.new;
  final GetStorageBoxesStorageBoxSnapshotPlanArgs =
      module_index.GetStorageBoxesStorageBoxSnapshotPlan.new;
  final GetVolumeArgs = module_index.GetVolumeArgs.new;
  final GetVolumeResult = module_index.GetVolumeResult.new;
  final GetVolumeResultArgs = module_index.GetVolumeResult.new;
  final GetVolumesArgs = module_index.GetVolumesArgs.new;
  final GetVolumesResult = module_index.GetVolumesResult.new;
  final GetVolumesResultArgs = module_index.GetVolumesResult.new;
  final GetVolumesVolume = module_index.GetVolumesVolume.new;
  final GetVolumesVolumeArgs = module_index.GetVolumesVolume.new;
  final GetZoneArgs = module_index.GetZoneArgs.new;
  final GetZoneAuthoritativeNameservers =
      module_index.GetZoneAuthoritativeNameservers.new;
  final GetZoneAuthoritativeNameserversArgs =
      module_index.GetZoneAuthoritativeNameservers.new;
  final GetZonePrimaryNameserver = module_index.GetZonePrimaryNameserver.new;
  final GetZonePrimaryNameserverArgs =
      module_index.GetZonePrimaryNameserver.new;
  final GetZoneResult = module_index.GetZoneResult.new;
  final GetZoneResultArgs = module_index.GetZoneResult.new;
  final GetZoneRrsetArgs = module_index.GetZoneRrsetArgs.new;
  final GetZoneRrsetRecord = module_index.GetZoneRrsetRecord.new;
  final GetZoneRrsetRecordArgs = module_index.GetZoneRrsetRecord.new;
  final GetZoneRrsetResult = module_index.GetZoneRrsetResult.new;
  final GetZoneRrsetResultArgs = module_index.GetZoneRrsetResult.new;
  final GetZoneRrsetsArgs = module_index.GetZoneRrsetsArgs.new;
  final GetZoneRrsetsResult = module_index.GetZoneRrsetsResult.new;
  final GetZoneRrsetsResultArgs = module_index.GetZoneRrsetsResult.new;
  final GetZoneRrsetsRrset = module_index.GetZoneRrsetsRrset.new;
  final GetZoneRrsetsRrsetArgs = module_index.GetZoneRrsetsRrset.new;
  final GetZoneRrsetsRrsetRecord = module_index.GetZoneRrsetsRrsetRecord.new;
  final GetZoneRrsetsRrsetRecordArgs =
      module_index.GetZoneRrsetsRrsetRecord.new;
  final GetZonesArgs = module_index.GetZonesArgs.new;
  final GetZonesResult = module_index.GetZonesResult.new;
  final GetZonesResultArgs = module_index.GetZonesResult.new;
  final GetZonesZone = module_index.GetZonesZone.new;
  final GetZonesZoneArgs = module_index.GetZonesZone.new;
  final GetZonesZoneAuthoritativeNameservers =
      module_index.GetZonesZoneAuthoritativeNameservers.new;
  final GetZonesZoneAuthoritativeNameserversArgs =
      module_index.GetZonesZoneAuthoritativeNameservers.new;
  final GetZonesZonePrimaryNameserver =
      module_index.GetZonesZonePrimaryNameserver.new;
  final GetZonesZonePrimaryNameserverArgs =
      module_index.GetZonesZonePrimaryNameserver.new;
  final IdnaArgs = module_index.IdnaArgs.new;
  final InferenceToken = module_index.InferenceToken.new;
  final InferenceTokenArgs = module_index.InferenceTokenArgs.new;
  final InferenceTokenCostCap = module_index.InferenceTokenCostCap.new;
  final InferenceTokenCostCapArgs = module_index.InferenceTokenCostCap.new;
  final InferenceTokenState = module_index.InferenceTokenState.new;
  final InferenceTokenStateArgs = module_index.InferenceTokenState.new;
  final LoadBalancer = module_index.LoadBalancer.new;
  final LoadBalancerAlgorithm = module_index.LoadBalancerAlgorithm.new;
  final LoadBalancerAlgorithmArgs = module_index.LoadBalancerAlgorithm.new;
  final LoadBalancerArgs = module_index.LoadBalancerArgs.new;
  final LoadBalancerNetwork = module_index.LoadBalancerNetwork.new;
  final LoadBalancerNetworkArgs = module_index.LoadBalancerNetworkArgs.new;
  final LoadBalancerNetworkState = module_index.LoadBalancerNetworkState.new;
  final LoadBalancerNetworkStateArgs =
      module_index.LoadBalancerNetworkState.new;
  final LoadBalancerService = module_index.LoadBalancerService.new;
  final LoadBalancerServiceArgs = module_index.LoadBalancerServiceArgs.new;
  final LoadBalancerServiceHealthCheck =
      module_index.LoadBalancerServiceHealthCheck.new;
  final LoadBalancerServiceHealthCheckArgs =
      module_index.LoadBalancerServiceHealthCheck.new;
  final LoadBalancerServiceHealthCheckHttp =
      module_index.LoadBalancerServiceHealthCheckHttp.new;
  final LoadBalancerServiceHealthCheckHttpArgs =
      module_index.LoadBalancerServiceHealthCheckHttp.new;
  final LoadBalancerServiceHttp = module_index.LoadBalancerServiceHttp.new;
  final LoadBalancerServiceHttpArgs = module_index.LoadBalancerServiceHttp.new;
  final LoadBalancerServiceState = module_index.LoadBalancerServiceState.new;
  final LoadBalancerServiceStateArgs =
      module_index.LoadBalancerServiceState.new;
  final LoadBalancerState = module_index.LoadBalancerState.new;
  final LoadBalancerStateArgs = module_index.LoadBalancerState.new;
  final LoadBalancerTarget = module_index.LoadBalancerTarget.new;
  final LoadBalancerTargetArgs = module_index.LoadBalancerTarget.new;
  final LoadBalancerTargetState = module_index.LoadBalancerTargetState.new;
  final LoadBalancerTargetStateArgs = module_index.LoadBalancerTargetState.new;
  final ManagedCertificate = module_index.ManagedCertificate.new;
  final ManagedCertificateArgs = module_index.ManagedCertificateArgs.new;
  final ManagedCertificateState = module_index.ManagedCertificateState.new;
  final ManagedCertificateStateArgs = module_index.ManagedCertificateState.new;
  final Network = module_index.Network.new;
  final NetworkArgs = module_index.NetworkArgs.new;
  final NetworkRoute = module_index.NetworkRoute.new;
  final NetworkRouteArgs = module_index.NetworkRouteArgs.new;
  final NetworkRouteState = module_index.NetworkRouteState.new;
  final NetworkRouteStateArgs = module_index.NetworkRouteState.new;
  final NetworkState = module_index.NetworkState.new;
  final NetworkStateArgs = module_index.NetworkState.new;
  final NetworkSubnet = module_index.NetworkSubnet.new;
  final NetworkSubnetArgs = module_index.NetworkSubnetArgs.new;
  final NetworkSubnetState = module_index.NetworkSubnetState.new;
  final NetworkSubnetStateArgs = module_index.NetworkSubnetState.new;
  final PlacementGroup = module_index.PlacementGroup.new;
  final PlacementGroupArgs = module_index.PlacementGroupArgs.new;
  final PlacementGroupState = module_index.PlacementGroupState.new;
  final PlacementGroupStateArgs = module_index.PlacementGroupState.new;
  final PrimaryIp = module_index.PrimaryIp.new;
  final PrimaryIpArgs = module_index.PrimaryIpArgs.new;
  final PrimaryIpState = module_index.PrimaryIpState.new;
  final PrimaryIpStateArgs = module_index.PrimaryIpState.new;
  final Rdns = module_index.Rdns.new;
  final RdnsArgs = module_index.RdnsArgs.new;
  final RdnsState = module_index.RdnsState.new;
  final RdnsStateArgs = module_index.RdnsState.new;
  final Server = module_index.Server.new;
  final ServerArgs = module_index.ServerArgs.new;
  final ServerNetwork = module_index.ServerNetwork.new;
  final ServerNetworkArgs = module_index.ServerNetwork.new;
  final ServerNetworkState = module_index.ServerNetworkState.new;
  final ServerNetworkStateArgs = module_index.ServerNetworkState.new;
  final ServerPublicNet = module_index.ServerPublicNet.new;
  final ServerPublicNetArgs = module_index.ServerPublicNet.new;
  final ServerState = module_index.ServerState.new;
  final ServerStateArgs = module_index.ServerState.new;
  final Snapshot = module_index.Snapshot.new;
  final SnapshotArgs = module_index.SnapshotArgs.new;
  final SnapshotState = module_index.SnapshotState.new;
  final SnapshotStateArgs = module_index.SnapshotState.new;
  final SshKey = module_index.SshKey.new;
  final SshKeyArgs = module_index.SshKeyArgs.new;
  final SshKeyState = module_index.SshKeyState.new;
  final SshKeyStateArgs = module_index.SshKeyState.new;
  final StorageBox = module_index.StorageBox.new;
  final StorageBoxAccessSettings = module_index.StorageBoxAccessSettings.new;
  final StorageBoxAccessSettingsArgs =
      module_index.StorageBoxAccessSettings.new;
  final StorageBoxArgs = module_index.StorageBoxArgs.new;
  final StorageBoxSnapshot = module_index.StorageBoxSnapshot.new;
  final StorageBoxSnapshotArgs = module_index.StorageBoxSnapshotArgs.new;
  final StorageBoxSnapshotPlan = module_index.StorageBoxSnapshotPlan.new;
  final StorageBoxSnapshotPlanArgs = module_index.StorageBoxSnapshotPlan.new;
  final StorageBoxSnapshotState = module_index.StorageBoxSnapshotState.new;
  final StorageBoxSnapshotStateArgs = module_index.StorageBoxSnapshotState.new;
  final StorageBoxState = module_index.StorageBoxState.new;
  final StorageBoxStateArgs = module_index.StorageBoxState.new;
  final StorageBoxSubaccount = module_index.StorageBoxSubaccount.new;
  final StorageBoxSubaccountAccessSettings =
      module_index.StorageBoxSubaccountAccessSettings.new;
  final StorageBoxSubaccountAccessSettingsArgs =
      module_index.StorageBoxSubaccountAccessSettings.new;
  final StorageBoxSubaccountArgs = module_index.StorageBoxSubaccountArgs.new;
  final StorageBoxSubaccountState = module_index.StorageBoxSubaccountState.new;
  final StorageBoxSubaccountStateArgs =
      module_index.StorageBoxSubaccountState.new;
  final TxtRecordArgs = module_index.TxtRecordArgs.new;
  final UploadedCertificate = module_index.UploadedCertificate.new;
  final UploadedCertificateArgs = module_index.UploadedCertificateArgs.new;
  final UploadedCertificateState = module_index.UploadedCertificateState.new;
  final UploadedCertificateStateArgs =
      module_index.UploadedCertificateState.new;
  final Volume = module_index.Volume.new;
  final VolumeArgs = module_index.VolumeArgs.new;
  final VolumeAttachment = module_index.VolumeAttachment.new;
  final VolumeAttachmentArgs = module_index.VolumeAttachmentArgs.new;
  final VolumeAttachmentState = module_index.VolumeAttachmentState.new;
  final VolumeAttachmentStateArgs = module_index.VolumeAttachmentState.new;
  final VolumeState = module_index.VolumeState.new;
  final VolumeStateArgs = module_index.VolumeState.new;
  final Zone = module_index.Zone.new;
  final ZoneArgs = module_index.ZoneArgs.new;
  final ZoneAuthoritativeNameservers =
      module_index.ZoneAuthoritativeNameservers.new;
  final ZoneAuthoritativeNameserversArgs =
      module_index.ZoneAuthoritativeNameservers.new;
  final ZonePrimaryNameserver = module_index.ZonePrimaryNameserver.new;
  final ZonePrimaryNameserverArgs = module_index.ZonePrimaryNameserver.new;
  final ZoneRecord = module_index.ZoneRecord.new;
  final ZoneRecordArgs = module_index.ZoneRecordArgs.new;
  final ZoneRecordState = module_index.ZoneRecordState.new;
  final ZoneRecordStateArgs = module_index.ZoneRecordState.new;
  final ZoneRrset = module_index.ZoneRrset.new;
  final ZoneRrsetArgs = module_index.ZoneRrsetArgs.new;
  final ZoneRrsetRecord = module_index.ZoneRrsetRecord.new;
  final ZoneRrsetRecordArgs = module_index.ZoneRrsetRecord.new;
  final ZoneRrsetState = module_index.ZoneRrsetState.new;
  final ZoneRrsetStateArgs = module_index.ZoneRrsetState.new;
  final ZoneState = module_index.ZoneState.new;
  final ZoneStateArgs = module_index.ZoneState.new;
  final getCertificate = module_index.getCertificate;
  final getCertificateOutput = module_index.getCertificateOutput;
  final getCertificates = module_index.getCertificates;
  final getCertificatesOutput = module_index.getCertificatesOutput;
  final getDatacenter = module_index.getDatacenter;
  final getDatacenterOutput = module_index.getDatacenterOutput;
  final getDatacenters = module_index.getDatacenters;
  final getDatacentersOutput = module_index.getDatacentersOutput;
  final getFirewall = module_index.getFirewall;
  final getFirewallOutput = module_index.getFirewallOutput;
  final getFirewalls = module_index.getFirewalls;
  final getFirewallsOutput = module_index.getFirewallsOutput;
  final getFloatingIp = module_index.getFloatingIp;
  final getFloatingIpOutput = module_index.getFloatingIpOutput;
  final getFloatingIps = module_index.getFloatingIps;
  final getFloatingIpsOutput = module_index.getFloatingIpsOutput;
  final getImage = module_index.getImage;
  final getImageOutput = module_index.getImageOutput;
  final getImages = module_index.getImages;
  final getImagesOutput = module_index.getImagesOutput;
  final getInferenceModel = module_index.getInferenceModel;
  final getInferenceModelOutput = module_index.getInferenceModelOutput;
  final getInferenceModels = module_index.getInferenceModels;
  final getInferenceModelsOutput = module_index.getInferenceModelsOutput;
  final getInferenceToken = module_index.getInferenceToken;
  final getInferenceTokenOutput = module_index.getInferenceTokenOutput;
  final getInferenceTokenType = module_index.getInferenceTokenType;
  final getInferenceTokenTypeOutput = module_index.getInferenceTokenTypeOutput;
  final getInferenceTokenTypes = module_index.getInferenceTokenTypes;
  final getInferenceTokenTypesOutput =
      module_index.getInferenceTokenTypesOutput;
  final getInferenceTokens = module_index.getInferenceTokens;
  final getInferenceTokensOutput = module_index.getInferenceTokensOutput;
  final getLoadBalancer = module_index.getLoadBalancer;
  final getLoadBalancerOutput = module_index.getLoadBalancerOutput;
  final getLoadBalancerType = module_index.getLoadBalancerType;
  final getLoadBalancerTypeOutput = module_index.getLoadBalancerTypeOutput;
  final getLoadBalancerTypes = module_index.getLoadBalancerTypes;
  final getLoadBalancerTypesOutput = module_index.getLoadBalancerTypesOutput;
  final getLoadBalancers = module_index.getLoadBalancers;
  final getLoadBalancersOutput = module_index.getLoadBalancersOutput;
  final getLocation = module_index.getLocation;
  final getLocationOutput = module_index.getLocationOutput;
  final getLocations = module_index.getLocations;
  final getLocationsOutput = module_index.getLocationsOutput;
  final getNetwork = module_index.getNetwork;
  final getNetworkMembers = module_index.getNetworkMembers;
  final getNetworkMembersOutput = module_index.getNetworkMembersOutput;
  final getNetworkOutput = module_index.getNetworkOutput;
  final getNetworks = module_index.getNetworks;
  final getNetworksOutput = module_index.getNetworksOutput;
  final getPlacementGroup = module_index.getPlacementGroup;
  final getPlacementGroupOutput = module_index.getPlacementGroupOutput;
  final getPlacementGroups = module_index.getPlacementGroups;
  final getPlacementGroupsOutput = module_index.getPlacementGroupsOutput;
  final getPrimaryIp = module_index.getPrimaryIp;
  final getPrimaryIpOutput = module_index.getPrimaryIpOutput;
  final getPrimaryIps = module_index.getPrimaryIps;
  final getPrimaryIpsOutput = module_index.getPrimaryIpsOutput;
  final getServer = module_index.getServer;
  final getServerOutput = module_index.getServerOutput;
  final getServerType = module_index.getServerType;
  final getServerTypeOutput = module_index.getServerTypeOutput;
  final getServerTypes = module_index.getServerTypes;
  final getServerTypesOutput = module_index.getServerTypesOutput;
  final getServers = module_index.getServers;
  final getServersOutput = module_index.getServersOutput;
  final getSshKey = module_index.getSshKey;
  final getSshKeyOutput = module_index.getSshKeyOutput;
  final getSshKeys = module_index.getSshKeys;
  final getSshKeysOutput = module_index.getSshKeysOutput;
  final getStorageBox = module_index.getStorageBox;
  final getStorageBoxOutput = module_index.getStorageBoxOutput;
  final getStorageBoxSnapshot = module_index.getStorageBoxSnapshot;
  final getStorageBoxSnapshotOutput = module_index.getStorageBoxSnapshotOutput;
  final getStorageBoxSnapshots = module_index.getStorageBoxSnapshots;
  final getStorageBoxSnapshotsOutput =
      module_index.getStorageBoxSnapshotsOutput;
  final getStorageBoxSubaccount = module_index.getStorageBoxSubaccount;
  final getStorageBoxSubaccountOutput =
      module_index.getStorageBoxSubaccountOutput;
  final getStorageBoxSubaccounts = module_index.getStorageBoxSubaccounts;
  final getStorageBoxSubaccountsOutput =
      module_index.getStorageBoxSubaccountsOutput;
  final getStorageBoxType = module_index.getStorageBoxType;
  final getStorageBoxTypeOutput = module_index.getStorageBoxTypeOutput;
  final getStorageBoxTypes = module_index.getStorageBoxTypes;
  final getStorageBoxTypesOutput = module_index.getStorageBoxTypesOutput;
  final getStorageBoxes = module_index.getStorageBoxes;
  final getStorageBoxesOutput = module_index.getStorageBoxesOutput;
  final getVolume = module_index.getVolume;
  final getVolumeOutput = module_index.getVolumeOutput;
  final getVolumes = module_index.getVolumes;
  final getVolumesOutput = module_index.getVolumesOutput;
  final getZone = module_index.getZone;
  final getZoneOutput = module_index.getZoneOutput;
  final getZoneRrset = module_index.getZoneRrset;
  final getZoneRrsetOutput = module_index.getZoneRrsetOutput;
  final getZoneRrsets = module_index.getZoneRrsets;
  final getZoneRrsetsOutput = module_index.getZoneRrsetsOutput;
  final getZones = module_index.getZones;
  final getZonesOutput = module_index.getZonesOutput;
  final idna = module_index.idna;
  final idnaOutput = module_index.idnaOutput;
  final txtRecord = module_index.txtRecord;
  final txtRecordOutput = module_index.txtRecordOutput;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Hcloud = module_providers.ProviderProvider.new;
  final HcloudArgs = module_providers.ProviderArgs.new;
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
