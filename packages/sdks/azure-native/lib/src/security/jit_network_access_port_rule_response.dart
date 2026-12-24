// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JitNetworkAccessPortRuleResponse({
  /// Mutually exclusive with the "allowedSourceAddressPrefixes" parameter. Should be an IP address or CIDR, for example "192.168.0.3" or "192.168.0.0/16".
  final pulumi.Input<String?>? allowedSourceAddressPrefix,

  /// Mutually exclusive with the "allowedSourceAddressPrefix" parameter.
  final pulumi.Input<List<String>?>? allowedSourceAddressPrefixes,

  /// Maximum duration requests can be made for. In ISO 8601 duration format. Minimum 5 minutes, maximum 1 day
  required final pulumi.Input<String> maxRequestAccessDuration,
  required final pulumi.Input<int> number,
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedSourceAddressPrefix': ?allowedSourceAddressPrefix,
      'allowedSourceAddressPrefixes': ?allowedSourceAddressPrefixes,
      'maxRequestAccessDuration': maxRequestAccessDuration,
      'number': number,
      'protocol': protocol,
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
      maxRequestAccessDuration: pulumi.decodeInput(
        map['maxRequestAccessDuration'],
        pulumi.decodeString,
      ),
      number: pulumi.decodeInput(map['number'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
