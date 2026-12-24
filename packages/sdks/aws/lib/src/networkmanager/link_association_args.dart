// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_link_association_link_association_args_doc}
/// The set of arguments for LinkAssociation.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_link_association_link_association_args_doc}
class const LinkAssociationArgs({
  /// ID of the device.
  required final pulumi.Input<String> deviceId,

  /// ID of the global network.
  required final pulumi.Input<String> globalNetworkId,

  /// ID of the link.
  required final pulumi.Input<String> linkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceId': deviceId,
      'globalNetworkId': globalNetworkId,
      'linkId': linkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceId: pulumi.decodeInput(map['deviceId'], pulumi.decodeString),
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeInput(map['linkId'], pulumi.decodeString),
    );
  }
}
