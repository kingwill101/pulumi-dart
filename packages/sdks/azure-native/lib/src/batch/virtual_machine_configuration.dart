// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_configuration.dart';
import 'data_disk.dart';
import 'disk_encryption_configuration.dart';
import 'image_reference.dart';
import 'node_placement_configuration.dart';
import 'osdisk.dart';
import 'security_profile.dart';
import 'service_artifact_reference.dart';
import 'vmextension.dart';
import 'windows_configuration.dart';

/// The configuration for compute nodes in a pool based on the Azure Virtual Machines infrastructure.
class const VirtualMachineConfiguration({
  /// If specified, setup is performed on each node in the pool to allow tasks to run in containers. All regular tasks and job manager tasks run on this pool must specify the containerSettings property, and all other tasks may specify it.
  final pulumi.Input<ContainerConfiguration?>? containerConfiguration,

  /// This property must be specified if the compute nodes in the pool need to have empty data disks attached to them.
  final pulumi.Input<List<DataDisk>?>? dataDisks,

  /// If specified, encryption is performed on each node in the pool during node provisioning.
  final pulumi.Input<DiskEncryptionConfiguration?>? diskEncryptionConfiguration,

  /// If specified, the extensions mentioned in this configuration will be installed on each node.
  final pulumi.Input<List<VMExtension>?>? extensions,

  /// A reference to an Azure Virtual Machines Marketplace image or the Azure Image resource of a custom Virtual Machine. To get the list of all imageReferences verified by Azure Batch, see the 'List supported node agent SKUs' operation.
  required final pulumi.Input<ImageReference> imageReference,

  /// This only applies to images that contain the Windows operating system, and should only be used when you hold valid on-premises licenses for the nodes which will be deployed. If omitted, no on-premises licensing discount is applied. Values are:
  ///
  /// Windows_Server - The on-premises license is for Windows Server.
  /// Windows_Client - The on-premises license is for Windows Client.
  final pulumi.Input<String?>? licenseType,

  /// The Batch node agent is a program that runs on each node in the pool, and provides the command-and-control interface between the node and the Batch service. There are different implementations of the node agent, known as SKUs, for different operating systems. You must specify a node agent SKU which matches the selected image reference. To get the list of supported node agent SKUs along with their list of verified image references, see the 'List supported node agent SKUs' operation.
  required final pulumi.Input<String> nodeAgentSkuId,

  /// This configuration will specify rules on how nodes in the pool will be physically allocated.
  final pulumi.Input<NodePlacementConfiguration?>? nodePlacementConfiguration,

  /// Contains configuration for ephemeral OSDisk settings.
  final pulumi.Input<OSDisk?>? osDisk,

  /// Specifies the security profile settings for the virtual machine or virtual machine scale set.
  final pulumi.Input<SecurityProfile?>? securityProfile,

  /// The service artifact reference id in the form of /subscriptions/{subscriptionId}/resourceGroups/{resourceGroup}/providers/Microsoft.Compute/galleries/{galleryName}/serviceArtifacts/{serviceArtifactName}/vmArtifactsProfiles/{vmArtifactsProfilesName}
  final pulumi.Input<ServiceArtifactReference?>? serviceArtifactReference,

  /// This property must not be specified if the imageReference specifies a Linux OS image.
  final pulumi.Input<WindowsConfiguration?>? windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerConfiguration,
            Map<String, dynamic>
          >(containerConfiguration, (value) => value.toMap()),
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) => pulumi.Input.encodeList<DataDisk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'diskEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionConfiguration,
            Map<String, dynamic>
          >(diskEncryptionConfiguration, (value) => value.toMap()),
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMExtension>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<VMExtension, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'imageReference':
          pulumi.Input.mapInputValue<ImageReference, Map<String, dynamic>>(
            imageReference,
            (value) => value.toMap(),
          ),
      'licenseType': ?licenseType,
      'nodeAgentSkuId': nodeAgentSkuId,
      'nodePlacementConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NodePlacementConfiguration,
            Map<String, dynamic>
          >(nodePlacementConfiguration, (value) => value.toMap()),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<OSDisk, Map<String, dynamic>>(
            osDisk,
            (value) => value.toMap(),
          ),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'serviceArtifactReference':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceArtifactReference,
            Map<String, dynamic>
          >(serviceArtifactReference, (value) => value.toMap()),
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsConfiguration,
            Map<String, dynamic>
          >(windowsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerConfiguration: pulumi.decodeOptionalObjectInput(
        map['containerConfiguration'],
        ContainerConfiguration.fromMap,
      ),
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, DataDisk.fromMap),
      ),
      diskEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionConfiguration'],
        DiskEncryptionConfiguration.fromMap,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(value, VMExtension.fromMap),
      ),
      imageReference: pulumi.decodeObjectInput(
        map['imageReference'],
        ImageReference.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      nodeAgentSkuId: pulumi.decodeInput(
        map['nodeAgentSkuId'],
        pulumi.decodeString,
      ),
      nodePlacementConfiguration: pulumi.decodeOptionalObjectInput(
        map['nodePlacementConfiguration'],
        NodePlacementConfiguration.fromMap,
      ),
      osDisk: pulumi.decodeOptionalObjectInput(map['osDisk'], OSDisk.fromMap),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfile.fromMap,
      ),
      serviceArtifactReference: pulumi.decodeOptionalObjectInput(
        map['serviceArtifactReference'],
        ServiceArtifactReference.fromMap,
      ),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        WindowsConfiguration.fromMap,
      ),
    );
  }
}
