// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoutersRouterNat({
  required final pulumi.Input<bool> enableEndpointIndependentMapping,
  required final pulumi.Input<int> icmpIdleTimeoutSec,
  required final pulumi.Input<int> minPortsPerVm,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> natIpAllocateOption,
  required final pulumi.Input<List<String>> natIps,
  required final pulumi.Input<String> sourceSubnetworkIpRangesToNat,
  required final pulumi.Input<int> tcpEstablishedIdleTimeoutSec,
  required final pulumi.Input<int> tcpTransitoryIdleTimeoutSec,
  required final pulumi.Input<int> udpIdleTimeoutSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableEndpointIndependentMapping': enableEndpointIndependentMapping,
      'icmpIdleTimeoutSec': icmpIdleTimeoutSec,
      'minPortsPerVm': minPortsPerVm,
      'name': name,
      'natIpAllocateOption': natIpAllocateOption,
      'natIps': natIps,
      'sourceSubnetworkIpRangesToNat': sourceSubnetworkIpRangesToNat,
      'tcpEstablishedIdleTimeoutSec': tcpEstablishedIdleTimeoutSec,
      'tcpTransitoryIdleTimeoutSec': tcpTransitoryIdleTimeoutSec,
      'udpIdleTimeoutSec': udpIdleTimeoutSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableEndpointIndependentMapping: pulumi.decodeInput(
        map['enableEndpointIndependentMapping'],
        pulumi.decodeBool,
      ),
      icmpIdleTimeoutSec: pulumi.decodeInput(
        map['icmpIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      minPortsPerVm: pulumi.decodeInput(map['minPortsPerVm'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      natIpAllocateOption: pulumi.decodeInput(
        map['natIpAllocateOption'],
        pulumi.decodeString,
      ),
      natIps: pulumi.decodeInput(
        map['natIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceSubnetworkIpRangesToNat: pulumi.decodeInput(
        map['sourceSubnetworkIpRangesToNat'],
        pulumi.decodeString,
      ),
      tcpEstablishedIdleTimeoutSec: pulumi.decodeInput(
        map['tcpEstablishedIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      tcpTransitoryIdleTimeoutSec: pulumi.decodeInput(
        map['tcpTransitoryIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      udpIdleTimeoutSec: pulumi.decodeInput(
        map['udpIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
