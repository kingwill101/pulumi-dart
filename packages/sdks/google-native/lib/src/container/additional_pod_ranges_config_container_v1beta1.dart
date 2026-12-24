// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AdditionalPodRangesConfig is the configuration for additional pod secondary ranges supporting the ClusterUpdate message.
class const AdditionalPodRangesConfigContainerV1beta1({
  /// Name for pod secondary ipv4 range which has the actual range defined ahead.
  final pulumi.Input<List<String>?>? podRangeNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'podRangeNames': ?podRangeNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podRangeNames: pulumi.decodeOptionalInput(
        map['podRangeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
