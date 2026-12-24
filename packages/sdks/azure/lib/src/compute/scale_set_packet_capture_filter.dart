// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetPacketCaptureFilter({
  /// The local IP Address to be filtered on. Specify `127.0.0.1` for a single address entry, `127.0.0.1-127.0.0.255` for a range and `127.0.0.1;127.0.0.5` for multiple entries. Multiple ranges and mixing ranges with multiple entries are currently not supported. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? localIpAddress,

  /// The local port to be filtered on. Specify `80` for single port entry, `80-85` for a range and `80;443;` for multiple entries. Multiple ranges and mixing ranges with multiple entries are currently not supported. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? localPort,

  /// The Protocol to be filtered on. Possible values include `Any`, `TCP` and `UDP`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> protocol,

  /// The remote IP Address to be filtered on. Specify `127.0.0.1` for a single address entry, `127.0.0.1-127.0.0.255` for a range and `127.0.0.1;127.0.0.5` for multiple entries. Multiple ranges and mixing ranges with multiple entries are currently not supported. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? remoteIpAddress,

  /// The remote port to be filtered on. Specify `80` for single port entry, `80-85` for a range and `80;443;` for multiple entries. Multiple ranges and mixing ranges with multiple entries are currently not supported. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? remotePort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localIpAddress': ?localIpAddress,
      'localPort': ?localPort,
      'protocol': protocol,
      'remoteIpAddress': ?remoteIpAddress,
      'remotePort': ?remotePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localIpAddress: pulumi.decodeOptionalInput(
        map['localIpAddress'],
        pulumi.decodeString,
      ),
      localPort: pulumi.decodeOptionalInput(
        map['localPort'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      remoteIpAddress: pulumi.decodeOptionalInput(
        map['remoteIpAddress'],
        pulumi.decodeString,
      ),
      remotePort: pulumi.decodeOptionalInput(
        map['remotePort'],
        pulumi.decodeString,
      ),
    );
  }
}
