// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ConnectionTrackingSpecification
class const ConnectionTrackingSpecificationResponse({
  /// Property tcpEstablishedTimeout
  final pulumi.Input<int?>? tcpEstablishedTimeout,

  /// Property udpStreamTimeout
  final pulumi.Input<int?>? udpStreamTimeout,

  /// Property udpTimeout
  final pulumi.Input<int?>? udpTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tcpEstablishedTimeout': ?tcpEstablishedTimeout,
      'udpStreamTimeout': ?udpStreamTimeout,
      'udpTimeout': ?udpTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tcpEstablishedTimeout: pulumi.decodeOptionalInput(
        map['tcpEstablishedTimeout'],
        pulumi.decodeInt,
      ),
      udpStreamTimeout: pulumi.decodeOptionalInput(
        map['udpStreamTimeout'],
        pulumi.decodeInt,
      ),
      udpTimeout: pulumi.decodeOptionalInput(
        map['udpTimeout'],
        pulumi.decodeInt,
      ),
    );
  }
}
