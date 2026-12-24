// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoutersRouterBgpPeer({
  required final pulumi.Input<String> advertiseMode,
  required final pulumi.Input<int> advertisedRoutePriority,
  required final pulumi.Input<String> enable,
  required final pulumi.Input<bool> enableIpv6,
  required final pulumi.Input<String> interfaceName,
  required final pulumi.Input<String> ipAddress,
  required final pulumi.Input<String> managementType,
  required final pulumi.Input<String> name,
  required final pulumi.Input<int> peerAsn,
  required final pulumi.Input<String> peerIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertiseMode': advertiseMode,
      'advertisedRoutePriority': advertisedRoutePriority,
      'enable': enable,
      'enableIpv6': enableIpv6,
      'interfaceName': interfaceName,
      'ipAddress': ipAddress,
      'managementType': managementType,
      'name': name,
      'peerAsn': peerAsn,
      'peerIpAddress': peerIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertiseMode: pulumi.decodeInput(
        map['advertiseMode'],
        pulumi.decodeString,
      ),
      advertisedRoutePriority: pulumi.decodeInput(
        map['advertisedRoutePriority'],
        pulumi.decodeInt,
      ),
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeString),
      enableIpv6: pulumi.decodeInput(map['enableIpv6'], pulumi.decodeBool),
      interfaceName: pulumi.decodeInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      managementType: pulumi.decodeInput(
        map['managementType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeInput(map['peerAsn'], pulumi.decodeInt),
      peerIpAddress: pulumi.decodeInput(
        map['peerIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
