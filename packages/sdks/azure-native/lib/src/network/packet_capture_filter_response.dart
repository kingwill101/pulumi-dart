// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter that is applied to packet capture request. Multiple filters can be applied.
class PacketCaptureFilterResponse {
  /// Local IP Address to be filtered on. Notation: "127.0.0.1" for single address entry. "127.0.0.1-127.0.0.255" for range. "127.0.0.1;127.0.0.5"? for multiple entries. Multiple ranges not currently supported. Mixing ranges with multiple entries not currently supported. Default = null.
  final pulumi.Input<String?>? localIPAddress;

  /// Local port to be filtered on. Notation: "80" for single port entry."80-85" for range. "80;443;" for multiple entries. Multiple ranges not currently supported. Mixing ranges with multiple entries not currently supported. Default = null.
  final pulumi.Input<String?>? localPort;

  /// Protocol to be filtered on.
  final pulumi.Input<String?>? protocol;

  /// Local IP Address to be filtered on. Notation: "127.0.0.1" for single address entry. "127.0.0.1-127.0.0.255" for range. "127.0.0.1;127.0.0.5;" for multiple entries. Multiple ranges not currently supported. Mixing ranges with multiple entries not currently supported. Default = null.
  final pulumi.Input<String?>? remoteIPAddress;

  /// Remote port to be filtered on. Notation: "80" for single port entry."80-85" for range. "80;443;" for multiple entries. Multiple ranges not currently supported. Mixing ranges with multiple entries not currently supported. Default = null.
  final pulumi.Input<String?>? remotePort;

  /// Creates a new [PacketCaptureFilterResponse].
  /// [localIPAddress] Local IP Address to be filtered on. Notation: "127.0.0.1" for single address entry. "127.0.0.1-127.0.0.255" for range. "127.0.0.1;127.0.0.5"? for multiple entries. Multiple ranges not currently supported. Mixing ranges with multiple entries not currently supported. Default = null.
  /// [localPort] Local port to be filtered on. Notation: "80" for single port entry."80-85" for range. "80;443;" for multiple entries. Multiple ranges not currently supported. Mixing ranges with multiple entries not currently supported. Default = null.
  /// [protocol] Protocol to be filtered on.
  /// [remoteIPAddress] Local IP Address to be filtered on. Notation: "127.0.0.1" for single address entry. "127.0.0.1-127.0.0.255" for range. "127.0.0.1;127.0.0.5;" for multiple entries. Multiple ranges not currently supported. Mixing ranges with multiple entries not currently supported. Default = null.
  /// [remotePort] Remote port to be filtered on. Notation: "80" for single port entry."80-85" for range. "80;443;" for multiple entries. Multiple ranges not currently supported. Mixing ranges with multiple entries not currently supported. Default = null.
  new({
    this.localIPAddress,
    this.localPort,
    pulumi.Input<String?>? protocol,
    this.remoteIPAddress,
    this.remotePort,
  }) : protocol = protocol ?? pulumi.Input.fromValue('Any');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localIPAddress': ?localIPAddress,
      'localPort': ?localPort,
      'protocol': ?protocol,
      'remoteIPAddress': ?remoteIPAddress,
      'remotePort': ?remotePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localIPAddress: pulumi.decodeOptionalInput(
        map['localIPAddress'],
        pulumi.decodeString,
      ),
      localPort: pulumi.decodeOptionalInput(
        map['localPort'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      remoteIPAddress: pulumi.decodeOptionalInput(
        map['remoteIPAddress'],
        pulumi.decodeString,
      ),
      remotePort: pulumi.decodeOptionalInput(
        map['remotePort'],
        pulumi.decodeString,
      ),
    );
  }
}
