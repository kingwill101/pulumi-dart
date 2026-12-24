// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectAttachmentL2ForwardingApplianceMappingInnerVlanToApplianceMapping({
  /// The inner appliance IP address.
  final pulumi.Input<String?>? innerApplianceIpAddress,

  /// List of inner VLAN tags.
  final pulumi.Input<List<String>?>? innerVlanTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'innerApplianceIpAddress': ?innerApplianceIpAddress,
      'innerVlanTags': ?innerVlanTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      innerApplianceIpAddress: pulumi.decodeOptionalInput(
        map['innerApplianceIpAddress'],
        pulumi.decodeString,
      ),
      innerVlanTags: pulumi.decodeOptionalInput(
        map['innerVlanTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
