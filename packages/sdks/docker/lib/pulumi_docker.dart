// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_docker/index.dart' as module_index;
import 'package:pulumi_docker/providers.dart' as module_providers;

final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final BuilderVersion = module_index.BuilderVersion.values;
  final BuildxBuilder = module_index.BuildxBuilder.new;
  final BuildxBuilderArgs = module_index.BuildxBuilderArgs.new;
  final BuildxBuilderDockerContainer =
      module_index.BuildxBuilderDockerContainer.new;
  final BuildxBuilderDockerContainerArgs =
      module_index.BuildxBuilderDockerContainer.new;
  final BuildxBuilderKubernetes = module_index.BuildxBuilderKubernetes.new;
  final BuildxBuilderKubernetesArgs = module_index.BuildxBuilderKubernetes.new;
  final BuildxBuilderKubernetesLimits =
      module_index.BuildxBuilderKubernetesLimits.new;
  final BuildxBuilderKubernetesLimitsArgs =
      module_index.BuildxBuilderKubernetesLimits.new;
  final BuildxBuilderKubernetesQemu =
      module_index.BuildxBuilderKubernetesQemu.new;
  final BuildxBuilderKubernetesQemuArgs =
      module_index.BuildxBuilderKubernetesQemu.new;
  final BuildxBuilderKubernetesRequests =
      module_index.BuildxBuilderKubernetesRequests.new;
  final BuildxBuilderKubernetesRequestsArgs =
      module_index.BuildxBuilderKubernetesRequests.new;
  final BuildxBuilderRemote = module_index.BuildxBuilderRemote.new;
  final BuildxBuilderRemoteArgs = module_index.BuildxBuilderRemote.new;
  final BuildxBuilderState = module_index.BuildxBuilderState.new;
  final BuildxBuilderStateArgs = module_index.BuildxBuilderState.new;
  final CacheFrom = module_index.CacheFrom.new;
  final CacheFromArgs = module_index.CacheFrom.new;
  final Container = module_index.Container.new;
  final ContainerArgs = module_index.ContainerArgs.new;
  final ContainerCapabilities = module_index.ContainerCapabilities.new;
  final ContainerCapabilitiesArgs = module_index.ContainerCapabilities.new;
  final ContainerDevice = module_index.ContainerDevice.new;
  final ContainerDeviceArgs = module_index.ContainerDevice.new;
  final ContainerDeviceReadBp = module_index.ContainerDeviceReadBp.new;
  final ContainerDeviceReadBpArgs = module_index.ContainerDeviceReadBp.new;
  final ContainerDeviceReadIop = module_index.ContainerDeviceReadIop.new;
  final ContainerDeviceReadIopArgs = module_index.ContainerDeviceReadIop.new;
  final ContainerDeviceRequest = module_index.ContainerDeviceRequest.new;
  final ContainerDeviceRequestArgs = module_index.ContainerDeviceRequest.new;
  final ContainerDeviceWriteBp = module_index.ContainerDeviceWriteBp.new;
  final ContainerDeviceWriteBpArgs = module_index.ContainerDeviceWriteBp.new;
  final ContainerDeviceWriteIop = module_index.ContainerDeviceWriteIop.new;
  final ContainerDeviceWriteIopArgs = module_index.ContainerDeviceWriteIop.new;
  final ContainerHealthcheck = module_index.ContainerHealthcheck.new;
  final ContainerHealthcheckArgs = module_index.ContainerHealthcheck.new;
  final ContainerHost = module_index.ContainerHost.new;
  final ContainerHostArgs = module_index.ContainerHost.new;
  final ContainerLabel = module_index.ContainerLabel.new;
  final ContainerLabelArgs = module_index.ContainerLabel.new;
  final ContainerMount = module_index.ContainerMount.new;
  final ContainerMountArgs = module_index.ContainerMount.new;
  final ContainerMountBindOptions = module_index.ContainerMountBindOptions.new;
  final ContainerMountBindOptionsArgs =
      module_index.ContainerMountBindOptions.new;
  final ContainerMountTmpfsOptions =
      module_index.ContainerMountTmpfsOptions.new;
  final ContainerMountTmpfsOptionsArgs =
      module_index.ContainerMountTmpfsOptions.new;
  final ContainerMountVolumeOptions =
      module_index.ContainerMountVolumeOptions.new;
  final ContainerMountVolumeOptionsArgs =
      module_index.ContainerMountVolumeOptions.new;
  final ContainerMountVolumeOptionsLabel =
      module_index.ContainerMountVolumeOptionsLabel.new;
  final ContainerMountVolumeOptionsLabelArgs =
      module_index.ContainerMountVolumeOptionsLabel.new;
  final ContainerNetworkData = module_index.ContainerNetworkData.new;
  final ContainerNetworkDataArgs = module_index.ContainerNetworkData.new;
  final ContainerNetworksAdvanced = module_index.ContainerNetworksAdvanced.new;
  final ContainerNetworksAdvancedArgs =
      module_index.ContainerNetworksAdvanced.new;
  final ContainerPort = module_index.ContainerPort.new;
  final ContainerPortArgs = module_index.ContainerPort.new;
  final ContainerState = module_index.ContainerState.new;
  final ContainerStateArgs = module_index.ContainerState.new;
  final ContainerUlimit = module_index.ContainerUlimit.new;
  final ContainerUlimitArgs = module_index.ContainerUlimit.new;
  final ContainerUpload = module_index.ContainerUpload.new;
  final ContainerUploadArgs = module_index.ContainerUpload.new;
  final ContainerVolume = module_index.ContainerVolume.new;
  final ContainerVolumeArgs = module_index.ContainerVolume.new;
  final DockerBuild = module_index.DockerBuild.new;
  final DockerBuildArgs = module_index.DockerBuild.new;
  final GetLogsArgs = module_index.GetLogsArgs.new;
  final GetLogsResult = module_index.GetLogsResult.new;
  final GetLogsResultArgs = module_index.GetLogsResult.new;
  final GetNetworkArgs = module_index.GetNetworkArgs.new;
  final GetNetworkContainer = module_index.GetNetworkContainer.new;
  final GetNetworkContainerArgs = module_index.GetNetworkContainer.new;
  final GetNetworkIpamConfig = module_index.GetNetworkIpamConfig.new;
  final GetNetworkIpamConfigArgs = module_index.GetNetworkIpamConfig.new;
  final GetNetworkResult = module_index.GetNetworkResult.new;
  final GetNetworkResultArgs = module_index.GetNetworkResult.new;
  final GetPluginArgs = module_index.GetPluginArgs.new;
  final GetPluginResult = module_index.GetPluginResult.new;
  final GetPluginResultArgs = module_index.GetPluginResult.new;
  final GetRegistryImageArgs = module_index.GetRegistryImageArgs.new;
  final GetRegistryImageManifestsArgs =
      module_index.GetRegistryImageManifestsArgs.new;
  final GetRegistryImageManifestsAuthConfig =
      module_index.GetRegistryImageManifestsAuthConfig.new;
  final GetRegistryImageManifestsAuthConfigArgs =
      module_index.GetRegistryImageManifestsAuthConfig.new;
  final GetRegistryImageManifestsManifest =
      module_index.GetRegistryImageManifestsManifest.new;
  final GetRegistryImageManifestsManifestArgs =
      module_index.GetRegistryImageManifestsManifest.new;
  final GetRegistryImageManifestsResult =
      module_index.GetRegistryImageManifestsResult.new;
  final GetRegistryImageManifestsResultArgs =
      module_index.GetRegistryImageManifestsResult.new;
  final GetRegistryImageResult = module_index.GetRegistryImageResult.new;
  final GetRegistryImageResultArgs = module_index.GetRegistryImageResult.new;
  final GetRemoteImageArgs = module_index.GetRemoteImageArgs.new;
  final GetRemoteImageResult = module_index.GetRemoteImageResult.new;
  final GetRemoteImageResultArgs = module_index.GetRemoteImageResult.new;
  final Image = module_index.Image.new;
  final ImageArgs = module_index.ImageArgs.new;
  final Network = module_index.Network.new;
  final NetworkArgs = module_index.NetworkArgs.new;
  final NetworkIpamConfig = module_index.NetworkIpamConfig.new;
  final NetworkIpamConfigArgs = module_index.NetworkIpamConfig.new;
  final NetworkLabel = module_index.NetworkLabel.new;
  final NetworkLabelArgs = module_index.NetworkLabel.new;
  final NetworkState = module_index.NetworkState.new;
  final NetworkStateArgs = module_index.NetworkState.new;
  final Plugin = module_index.Plugin.new;
  final PluginArgs = module_index.PluginArgs.new;
  final PluginGrantPermission = module_index.PluginGrantPermission.new;
  final PluginGrantPermissionArgs = module_index.PluginGrantPermission.new;
  final PluginState = module_index.PluginState.new;
  final PluginStateArgs = module_index.PluginState.new;
  final ProviderRegistryAuth = module_index.ProviderRegistryAuth.new;
  final ProviderRegistryAuthArgs = module_index.ProviderRegistryAuth.new;
  final Registry = module_index.Registry.new;
  final RegistryArgs = module_index.Registry.new;
  final RegistryImage = module_index.RegistryImage.new;
  final RegistryImageArgs = module_index.RegistryImageArgs.new;
  final RegistryImageAuthConfig = module_index.RegistryImageAuthConfig.new;
  final RegistryImageAuthConfigArgs = module_index.RegistryImageAuthConfig.new;
  final RegistryImageBuild = module_index.RegistryImageBuild.new;
  final RegistryImageBuildArgs = module_index.RegistryImageBuild.new;
  final RegistryImageBuildAuthConfig =
      module_index.RegistryImageBuildAuthConfig.new;
  final RegistryImageBuildAuthConfigArgs =
      module_index.RegistryImageBuildAuthConfig.new;
  final RegistryImageBuildSecret = module_index.RegistryImageBuildSecret.new;
  final RegistryImageBuildSecretArgs =
      module_index.RegistryImageBuildSecret.new;
  final RegistryImageBuildUlimit = module_index.RegistryImageBuildUlimit.new;
  final RegistryImageBuildUlimitArgs =
      module_index.RegistryImageBuildUlimit.new;
  final RegistryImageState = module_index.RegistryImageState.new;
  final RegistryImageStateArgs = module_index.RegistryImageState.new;
  final RemoteImage = module_index.RemoteImage.new;
  final RemoteImageArgs = module_index.RemoteImageArgs.new;
  final RemoteImageBuild = module_index.RemoteImageBuild.new;
  final RemoteImageBuildArgs = module_index.RemoteImageBuild.new;
  final RemoteImageBuildAuthConfig =
      module_index.RemoteImageBuildAuthConfig.new;
  final RemoteImageBuildAuthConfigArgs =
      module_index.RemoteImageBuildAuthConfig.new;
  final RemoteImageBuildSecret = module_index.RemoteImageBuildSecret.new;
  final RemoteImageBuildSecretArgs = module_index.RemoteImageBuildSecret.new;
  final RemoteImageBuildUlimit = module_index.RemoteImageBuildUlimit.new;
  final RemoteImageBuildUlimitArgs = module_index.RemoteImageBuildUlimit.new;
  final RemoteImageState = module_index.RemoteImageState.new;
  final RemoteImageStateArgs = module_index.RemoteImageState.new;
  final Secret = module_index.Secret.new;
  final SecretArgs = module_index.SecretArgs.new;
  final SecretLabel = module_index.SecretLabel.new;
  final SecretLabelArgs = module_index.SecretLabel.new;
  final SecretState = module_index.SecretState.new;
  final SecretStateArgs = module_index.SecretState.new;
  final Service = module_index.Service.new;
  final ServiceArgs = module_index.ServiceArgs.new;
  final ServiceAuth = module_index.ServiceAuth.new;
  final ServiceAuthArgs = module_index.ServiceAuth.new;
  final ServiceConfig = module_index.ServiceConfig.new;
  final ServiceConfigArgs = module_index.ServiceConfigArgs.new;
  final ServiceConfigLabel = module_index.ServiceConfigLabel.new;
  final ServiceConfigLabelArgs = module_index.ServiceConfigLabel.new;
  final ServiceConfigState = module_index.ServiceConfigState.new;
  final ServiceConfigStateArgs = module_index.ServiceConfigState.new;
  final ServiceConvergeConfig = module_index.ServiceConvergeConfig.new;
  final ServiceConvergeConfigArgs = module_index.ServiceConvergeConfig.new;
  final ServiceEndpointSpec = module_index.ServiceEndpointSpec.new;
  final ServiceEndpointSpecArgs = module_index.ServiceEndpointSpec.new;
  final ServiceEndpointSpecPort = module_index.ServiceEndpointSpecPort.new;
  final ServiceEndpointSpecPortArgs = module_index.ServiceEndpointSpecPort.new;
  final ServiceLabel = module_index.ServiceLabel.new;
  final ServiceLabelArgs = module_index.ServiceLabel.new;
  final ServiceMode = module_index.ServiceMode.new;
  final ServiceModeArgs = module_index.ServiceMode.new;
  final ServiceModeReplicated = module_index.ServiceModeReplicated.new;
  final ServiceModeReplicatedArgs = module_index.ServiceModeReplicated.new;
  final ServiceRollbackConfig = module_index.ServiceRollbackConfig.new;
  final ServiceRollbackConfigArgs = module_index.ServiceRollbackConfig.new;
  final ServiceState = module_index.ServiceState.new;
  final ServiceStateArgs = module_index.ServiceState.new;
  final ServiceTaskSpec = module_index.ServiceTaskSpec.new;
  final ServiceTaskSpecArgs = module_index.ServiceTaskSpec.new;
  final ServiceTaskSpecContainerSpec =
      module_index.ServiceTaskSpecContainerSpec.new;
  final ServiceTaskSpecContainerSpecArgs =
      module_index.ServiceTaskSpecContainerSpec.new;
  final ServiceTaskSpecContainerSpecConfig =
      module_index.ServiceTaskSpecContainerSpecConfig.new;
  final ServiceTaskSpecContainerSpecConfigArgs =
      module_index.ServiceTaskSpecContainerSpecConfig.new;
  final ServiceTaskSpecContainerSpecDnsConfig =
      module_index.ServiceTaskSpecContainerSpecDnsConfig.new;
  final ServiceTaskSpecContainerSpecDnsConfigArgs =
      module_index.ServiceTaskSpecContainerSpecDnsConfig.new;
  final ServiceTaskSpecContainerSpecHealthcheck =
      module_index.ServiceTaskSpecContainerSpecHealthcheck.new;
  final ServiceTaskSpecContainerSpecHealthcheckArgs =
      module_index.ServiceTaskSpecContainerSpecHealthcheck.new;
  final ServiceTaskSpecContainerSpecHost =
      module_index.ServiceTaskSpecContainerSpecHost.new;
  final ServiceTaskSpecContainerSpecHostArgs =
      module_index.ServiceTaskSpecContainerSpecHost.new;
  final ServiceTaskSpecContainerSpecLabel =
      module_index.ServiceTaskSpecContainerSpecLabel.new;
  final ServiceTaskSpecContainerSpecLabelArgs =
      module_index.ServiceTaskSpecContainerSpecLabel.new;
  final ServiceTaskSpecContainerSpecMount =
      module_index.ServiceTaskSpecContainerSpecMount.new;
  final ServiceTaskSpecContainerSpecMountArgs =
      module_index.ServiceTaskSpecContainerSpecMount.new;
  final ServiceTaskSpecContainerSpecMountBindOptions =
      module_index.ServiceTaskSpecContainerSpecMountBindOptions.new;
  final ServiceTaskSpecContainerSpecMountBindOptionsArgs =
      module_index.ServiceTaskSpecContainerSpecMountBindOptions.new;
  final ServiceTaskSpecContainerSpecMountTmpfsOptions =
      module_index.ServiceTaskSpecContainerSpecMountTmpfsOptions.new;
  final ServiceTaskSpecContainerSpecMountTmpfsOptionsArgs =
      module_index.ServiceTaskSpecContainerSpecMountTmpfsOptions.new;
  final ServiceTaskSpecContainerSpecMountVolumeOptions =
      module_index.ServiceTaskSpecContainerSpecMountVolumeOptions.new;
  final ServiceTaskSpecContainerSpecMountVolumeOptionsArgs =
      module_index.ServiceTaskSpecContainerSpecMountVolumeOptions.new;
  final ServiceTaskSpecContainerSpecMountVolumeOptionsLabel =
      module_index.ServiceTaskSpecContainerSpecMountVolumeOptionsLabel.new;
  final ServiceTaskSpecContainerSpecMountVolumeOptionsLabelArgs =
      module_index.ServiceTaskSpecContainerSpecMountVolumeOptionsLabel.new;
  final ServiceTaskSpecContainerSpecPrivileges =
      module_index.ServiceTaskSpecContainerSpecPrivileges.new;
  final ServiceTaskSpecContainerSpecPrivilegesArgs =
      module_index.ServiceTaskSpecContainerSpecPrivileges.new;
  final ServiceTaskSpecContainerSpecPrivilegesCredentialSpec =
      module_index.ServiceTaskSpecContainerSpecPrivilegesCredentialSpec.new;
  final ServiceTaskSpecContainerSpecPrivilegesCredentialSpecArgs =
      module_index.ServiceTaskSpecContainerSpecPrivilegesCredentialSpec.new;
  final ServiceTaskSpecContainerSpecPrivilegesSeLinuxContext =
      module_index.ServiceTaskSpecContainerSpecPrivilegesSeLinuxContext.new;
  final ServiceTaskSpecContainerSpecPrivilegesSeLinuxContextArgs =
      module_index.ServiceTaskSpecContainerSpecPrivilegesSeLinuxContext.new;
  final ServiceTaskSpecContainerSpecSecret =
      module_index.ServiceTaskSpecContainerSpecSecret.new;
  final ServiceTaskSpecContainerSpecSecretArgs =
      module_index.ServiceTaskSpecContainerSpecSecret.new;
  final ServiceTaskSpecLogDriver = module_index.ServiceTaskSpecLogDriver.new;
  final ServiceTaskSpecLogDriverArgs =
      module_index.ServiceTaskSpecLogDriver.new;
  final ServiceTaskSpecNetworksAdvanced =
      module_index.ServiceTaskSpecNetworksAdvanced.new;
  final ServiceTaskSpecNetworksAdvancedArgs =
      module_index.ServiceTaskSpecNetworksAdvanced.new;
  final ServiceTaskSpecPlacement = module_index.ServiceTaskSpecPlacement.new;
  final ServiceTaskSpecPlacementArgs =
      module_index.ServiceTaskSpecPlacement.new;
  final ServiceTaskSpecPlacementPlatform =
      module_index.ServiceTaskSpecPlacementPlatform.new;
  final ServiceTaskSpecPlacementPlatformArgs =
      module_index.ServiceTaskSpecPlacementPlatform.new;
  final ServiceTaskSpecResources = module_index.ServiceTaskSpecResources.new;
  final ServiceTaskSpecResourcesArgs =
      module_index.ServiceTaskSpecResources.new;
  final ServiceTaskSpecResourcesLimits =
      module_index.ServiceTaskSpecResourcesLimits.new;
  final ServiceTaskSpecResourcesLimitsArgs =
      module_index.ServiceTaskSpecResourcesLimits.new;
  final ServiceTaskSpecResourcesReservation =
      module_index.ServiceTaskSpecResourcesReservation.new;
  final ServiceTaskSpecResourcesReservationArgs =
      module_index.ServiceTaskSpecResourcesReservation.new;
  final ServiceTaskSpecResourcesReservationGenericResources =
      module_index.ServiceTaskSpecResourcesReservationGenericResources.new;
  final ServiceTaskSpecResourcesReservationGenericResourcesArgs =
      module_index.ServiceTaskSpecResourcesReservationGenericResources.new;
  final ServiceTaskSpecRestartPolicy =
      module_index.ServiceTaskSpecRestartPolicy.new;
  final ServiceTaskSpecRestartPolicyArgs =
      module_index.ServiceTaskSpecRestartPolicy.new;
  final ServiceUpdateConfig = module_index.ServiceUpdateConfig.new;
  final ServiceUpdateConfigArgs = module_index.ServiceUpdateConfig.new;
  final Tag = module_index.Tag.new;
  final TagArgs = module_index.TagArgs.new;
  final TagState = module_index.TagState.new;
  final TagStateArgs = module_index.TagState.new;
  final Volume = module_index.Volume.new;
  final VolumeArgs = module_index.VolumeArgs.new;
  final VolumeCluster = module_index.VolumeCluster.new;
  final VolumeClusterArgs = module_index.VolumeCluster.new;
  final VolumeLabel = module_index.VolumeLabel.new;
  final VolumeLabelArgs = module_index.VolumeLabel.new;
  final VolumeState = module_index.VolumeState.new;
  final VolumeStateArgs = module_index.VolumeState.new;
  final getLogs = module_index.getLogs;
  final getLogsOutput = module_index.getLogsOutput;
  final getNetwork = module_index.getNetwork;
  final getNetworkOutput = module_index.getNetworkOutput;
  final getPlugin = module_index.getPlugin;
  final getPluginOutput = module_index.getPluginOutput;
  final getRegistryImage = module_index.getRegistryImage;
  final getRegistryImageManifests = module_index.getRegistryImageManifests;
  final getRegistryImageManifestsOutput =
      module_index.getRegistryImageManifestsOutput;
  final getRegistryImageOutput = module_index.getRegistryImageOutput;
  final getRemoteImage = module_index.getRemoteImage;
  final getRemoteImageOutput = module_index.getRemoteImageOutput;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Docker = module_providers.ProviderProvider.new;
  final DockerArgs = module_providers.ProviderArgs.new;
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
