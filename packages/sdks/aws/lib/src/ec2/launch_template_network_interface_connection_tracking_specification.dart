// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchTemplateNetworkInterfaceConnectionTrackingSpecification({
  /// Timeout (in seconds) for idle TCP connections in an established state. Min: 60 seconds. Max: 432000 seconds (5 days). Default: 432000 seconds. Recommended: Less than 432000 seconds.
  final pulumi.Input<int?>? tcpEstablishedTimeout,

  /// Timeout (in seconds) for idle UDP flows classified as streams which have seen more than one request-response transaction. Min: 60 seconds. Max: 180 seconds (3 minutes). Default: 180 seconds.
  final pulumi.Input<int?>? udpStreamTimeout,

  /// Timeout (in seconds) for idle UDP flows that have seen traffic only in a single direction or a single request-response transaction. Min: 30 seconds. Max: 60 seconds. Default: 30 seconds.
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
