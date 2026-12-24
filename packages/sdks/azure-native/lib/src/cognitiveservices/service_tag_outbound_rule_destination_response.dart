// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service Tag destination for an outbound rule.
class const ServiceTagOutboundRuleDestinationResponse({
  /// The action for the service tag outbound rule.
  final pulumi.Input<String?>? action,

  /// Optional address prefixes. If provided, the serviceTag property will be ignored.
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// Destination port ranges.
  final pulumi.Input<String?>? portRanges,

  /// Network protocol used by the service tag rule.
  final pulumi.Input<String?>? protocol,

  /// Name of the Azure service tag to target.
  final pulumi.Input<String?>? serviceTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'addressPrefixes': ?addressPrefixes,
      'portRanges': ?portRanges,
      'protocol': ?protocol,
      'serviceTag': ?serviceTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      serviceTag: pulumi.decodeOptionalInput(
        map['serviceTag'],
        pulumi.decodeString,
      ),
    );
  }
}
