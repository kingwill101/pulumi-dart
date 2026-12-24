// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service Tag destination for a Service Tag Outbound Rule for the managed network of a machine learning workspace.
class const ServiceTagDestinationResponse({
  /// The action enum for networking rule.
  final pulumi.Input<String?>? action,

  /// Optional, if provided, the ServiceTag property will be ignored.
  final pulumi.Input<List<String>?>? addressPrefixes,
  final pulumi.Input<String?>? portRanges,
  final pulumi.Input<String?>? protocol,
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
