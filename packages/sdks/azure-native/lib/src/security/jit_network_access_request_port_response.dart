// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JitNetworkAccessRequestPortResponse({
  /// Mutually exclusive with the "allowedSourceAddressPrefixes" parameter. Should be an IP address or CIDR, for example "192.168.0.3" or "192.168.0.0/16".
  final pulumi.Input<String?>? allowedSourceAddressPrefix,

  /// Mutually exclusive with the "allowedSourceAddressPrefix" parameter.
  final pulumi.Input<List<String>?>? allowedSourceAddressPrefixes,

  /// The date & time at which the request ends in UTC
  required final pulumi.Input<String> endTimeUtc,

  /// The port which is mapped to this port's `number` in the Azure Firewall, if applicable
  final pulumi.Input<int?>? mappedPort,
  required final pulumi.Input<int> number,

  /// The status of the port
  required final pulumi.Input<String> status,

  /// A description of why the `status` has its value
  required final pulumi.Input<String> statusReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedSourceAddressPrefix': ?allowedSourceAddressPrefix,
      'allowedSourceAddressPrefixes': ?allowedSourceAddressPrefixes,
      'endTimeUtc': endTimeUtc,
      'mappedPort': ?mappedPort,
      'number': number,
      'status': status,
      'statusReason': statusReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSourceAddressPrefix: pulumi.decodeOptionalInput(
        map['allowedSourceAddressPrefix'],
        pulumi.decodeString,
      ),
      allowedSourceAddressPrefixes: pulumi.decodeOptionalInput(
        map['allowedSourceAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      mappedPort: pulumi.decodeOptionalInput(
        map['mappedPort'],
        pulumi.decodeInt,
      ),
      number: pulumi.decodeInput(map['number'], pulumi.decodeInt),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
    );
  }
}
