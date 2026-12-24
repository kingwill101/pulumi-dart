// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_netapp_volume_attachment_netapp_volume_attachment_args_doc}
/// The set of arguments for NetappVolumeAttachment.
/// {@endtemplate}
/// {@macro pulumi_avs_netapp_volume_attachment_netapp_volume_attachment_args_doc}
class const NetappVolumeAttachmentArgs({
  /// The name which should be used for this Azure VMware Solution Private Cloud Netapp File Volume Attachment. Changing this forces a new Azure VMware Solution Private Cloud Netapp File Volume Attachment to be created.
  final pulumi.Input<String?>? name,

  /// The netapp file volume for this Azure VMware Solution Private Cloud Netapp File Volume Attachment to connect to. Changing this forces a new Azure VMware Solution Private Cloud Netapp File Volume Attachment to be created.
  required final pulumi.Input<String> netappVolumeId,

  /// The vmware cluster for this Azure VMware Solution Private Cloud Netapp File Volume Attachment to associated to. Changing this forces a new Azure VMware Solution Private Cloud Netapp File Volume Attachment to be created.
  ///
  /// &gt; **Note:** please follow the prerequisites mentioned in this [article](https://learn.microsoft.com/en-us/azure/azure-vmware/attach-azure-netapp-files-to-azure-vmware-solution-hosts?tabs=azure-portal#prerequisites) before associating the netapp file volume to the Azure VMware Solution hosts.
  required final pulumi.Input<String> vmwareClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'netappVolumeId': netappVolumeId,
      'vmwareClusterId': vmwareClusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      netappVolumeId: pulumi.decodeInput(
        map['netappVolumeId'],
        pulumi.decodeString,
      ),
      vmwareClusterId: pulumi.decodeInput(
        map['vmwareClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
