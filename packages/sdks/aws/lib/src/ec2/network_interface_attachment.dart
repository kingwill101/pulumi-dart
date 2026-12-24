// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInterfaceAttachment({
  /// ID of the network interface attachment.
  final pulumi.Input<String?>? attachmentId,

  /// Integer to define the devices index.
  required final pulumi.Input<int> deviceIndex,

  /// ID of the instance to attach to.
  required final pulumi.Input<String> instance,

  /// Index of the network card. Specify a value greater than 0 when using multiple network cards, which are supported by [some instance types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-eni.html#network-cards). The default is 0.
  final pulumi.Input<int?>? networkCardIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': ?attachmentId,
      'deviceIndex': deviceIndex,
      'instance': instance,
      'networkCardIndex': ?networkCardIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      deviceIndex: pulumi.decodeInput(map['deviceIndex'], pulumi.decodeInt),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      networkCardIndex: pulumi.decodeOptionalInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
    );
  }
}
