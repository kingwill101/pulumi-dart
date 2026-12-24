// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration associated with the allocated antenna.
class const ContactsPropertiesResponseAntennaConfiguration({
  /// The destination IP a packet can be sent to. This would for example be the TCP endpoint you would send data to.
  final pulumi.Input<String?>? destinationIp,

  /// List of Source IP
  final pulumi.Input<List<String>?>? sourceIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationIp': ?destinationIp,
      'sourceIps': ?sourceIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationIp: pulumi.decodeOptionalInput(
        map['destinationIp'],
        pulumi.decodeString,
      ),
      sourceIps: pulumi.decodeOptionalInput(
        map['sourceIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
