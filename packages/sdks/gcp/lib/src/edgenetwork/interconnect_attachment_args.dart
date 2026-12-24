// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edgenetwork_interconnect_attachment_interconnect_attachment_args_doc}
/// The set of arguments for InterconnectAttachment.
/// {@endtemplate}
/// {@macro pulumi_edgenetwork_interconnect_attachment_interconnect_attachment_args_doc}
class const InterconnectAttachmentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A free-text description of the resource. Max length 1024 characters.
  final pulumi.Input<String?>? description,

  /// The ID of the underlying interconnect that this attachment's traffic will traverse through.
  required final pulumi.Input<String> interconnect,

  /// A unique ID that identifies this interconnect attachment.
  required final pulumi.Input<String> interconnectAttachmentId,

  /// Labels associated with this resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The Google Cloud region to which the target Distributed Cloud Edge zone belongs.
  required final pulumi.Input<String> location,

  /// IP (L3) MTU value of the virtual edge cloud. Default value is `1500`. Possible values are: `1500`, `9000`.
  final pulumi.Input<int?>? mtu,

  /// The ID of the network to which this interconnect attachment belongs.
  /// Must be of the form: `projects/{{project}}/locations/{{location}}/zones/{{zone}}/networks/{{network_id}}`
  required final pulumi.Input<String> network,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// VLAN ID provided by user. Must be site-wise unique.
  required final pulumi.Input<int> vlanId,

  /// The name of the target Distributed Cloud Edge zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'interconnect': interconnect,
      'interconnectAttachmentId': interconnectAttachmentId,
      'labels': ?labels,
      'location': location,
      'mtu': ?mtu,
      'network': network,
      'project': ?project,
      'vlanId': vlanId,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      interconnect: pulumi.decodeInput(
        map['interconnect'],
        pulumi.decodeString,
      ),
      interconnectAttachmentId: pulumi.decodeInput(
        map['interconnectAttachmentId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      mtu: pulumi.decodeOptionalInput(map['mtu'], pulumi.decodeInt),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeInt),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
