// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContactProfileLinkChannelEndPoint({
  /// Name of an end point.
  required final pulumi.Input<String> endPointName,

  /// IP address of an end point.
  final pulumi.Input<String?>? ipAddress,

  /// TCP port to listen on to receive data.
  required final pulumi.Input<String> port,

  /// Protocol of an end point. Possible values are `TCP` and `UDP`.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endPointName': endPointName,
      'ipAddress': ?ipAddress,
      'port': port,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endPointName: pulumi.decodeInput(
        map['endPointName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
