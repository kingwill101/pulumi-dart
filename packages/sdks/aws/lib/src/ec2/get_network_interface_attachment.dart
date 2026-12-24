// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInterfaceAttachment({
  /// ID of the network interface attachment.
  required final pulumi.Input<String> attachmentId,

  /// Device index of the network interface attachment on the instance.
  required final pulumi.Input<int> deviceIndex,

  /// ID of the instance.
  required final pulumi.Input<String> instanceId,

  /// AWS account ID of the owner of the instance.
  required final pulumi.Input<String> instanceOwnerId,

  /// Index of the network card.
  required final pulumi.Input<int> networkCardIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': attachmentId,
      'deviceIndex': deviceIndex,
      'instanceId': instanceId,
      'instanceOwnerId': instanceOwnerId,
      'networkCardIndex': networkCardIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      deviceIndex: pulumi.decodeInput(map['deviceIndex'], pulumi.decodeInt),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      instanceOwnerId: pulumi.decodeInput(
        map['instanceOwnerId'],
        pulumi.decodeString,
      ),
      networkCardIndex: pulumi.decodeInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
    );
  }
}
