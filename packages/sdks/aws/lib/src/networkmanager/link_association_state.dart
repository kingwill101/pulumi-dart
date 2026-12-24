// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LinkAssociation resources.
class const LinkAssociationState({
  /// ID of the device.
  final pulumi.Input<String?>? deviceId,

  /// ID of the global network.
  final pulumi.Input<String?>? globalNetworkId,

  /// ID of the link.
  final pulumi.Input<String?>? linkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceId': ?deviceId,
      'globalNetworkId': ?globalNetworkId,
      'linkId': ?linkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceId: pulumi.decodeOptionalInput(
        map['deviceId'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeOptionalInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
    );
  }
}
