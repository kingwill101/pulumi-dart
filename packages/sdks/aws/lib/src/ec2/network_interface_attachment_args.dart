// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_network_interface_attachment_network_interface_attachment_args_doc}
/// The set of arguments for NetworkInterfaceAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2_network_interface_attachment_network_interface_attachment_args_doc}
class const NetworkInterfaceAttachmentArgs({
  /// Network interface index (int).
  required final pulumi.Input<int> deviceIndex,

  /// Instance ID to attach.
  required final pulumi.Input<String> instanceId,

  /// Index of the network card. Specify a value greater than 0 when using multiple network cards, which are supported by [some instance types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-eni.html#network-cards). The default is 0.
  final pulumi.Input<int?>? networkCardIndex,

  /// ENI ID to attach.
  required final pulumi.Input<String> networkInterfaceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceIndex': deviceIndex,
      'instanceId': instanceId,
      'networkCardIndex': ?networkCardIndex,
      'networkInterfaceId': networkInterfaceId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceIndex: pulumi.decodeInput(map['deviceIndex'], pulumi.decodeInt),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      networkCardIndex: pulumi.decodeOptionalInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
