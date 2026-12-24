// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpnConcentrator resources.
class const VpnConcentratorState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the transit gateway attachment created for the VPN concentrator.
  final pulumi.Input<String?>? transitGatewayAttachmentId,

  /// ID of the transit gateway to attach the VPN concentrator to.
  final pulumi.Input<String?>? transitGatewayId,

  /// Type of VPN concentrator. Valid value: `ipsec.1`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,

  /// ID of the VPN Concentrator.
  final pulumi.Input<String?>? vpnConcentratorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayId': ?transitGatewayId,
      'type': ?type,
      'vpnConcentratorId': ?vpnConcentratorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vpnConcentratorId: pulumi.decodeOptionalInput(
        map['vpnConcentratorId'],
        pulumi.decodeString,
      ),
    );
  }
}
