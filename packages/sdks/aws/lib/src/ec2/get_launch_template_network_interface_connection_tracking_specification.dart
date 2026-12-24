// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateNetworkInterfaceConnectionTrackingSpecification({
  required final pulumi.Input<int> tcpEstablishedTimeout,
  required final pulumi.Input<int> udpStreamTimeout,
  required final pulumi.Input<int> udpTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tcpEstablishedTimeout': tcpEstablishedTimeout,
      'udpStreamTimeout': udpStreamTimeout,
      'udpTimeout': udpTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tcpEstablishedTimeout: pulumi.decodeInput(
        map['tcpEstablishedTimeout'],
        pulumi.decodeInt,
      ),
      udpStreamTimeout: pulumi.decodeInput(
        map['udpStreamTimeout'],
        pulumi.decodeInt,
      ),
      udpTimeout: pulumi.decodeInput(map['udpTimeout'], pulumi.decodeInt),
    );
  }
}
