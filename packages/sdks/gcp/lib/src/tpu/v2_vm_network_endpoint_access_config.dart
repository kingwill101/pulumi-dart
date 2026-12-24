// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2VmNetworkEndpointAccessConfig({
  /// (Output)
  /// An external IP address associated with the TPU worker.
  final pulumi.Input<String?>? externalIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'externalIp': ?externalIp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIp: pulumi.decodeOptionalInput(
        map['externalIp'],
        pulumi.decodeString,
      ),
    );
  }
}
