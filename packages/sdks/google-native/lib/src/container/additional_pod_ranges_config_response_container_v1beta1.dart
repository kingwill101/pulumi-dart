// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'range_info_response_container_v1beta1.dart';

/// AdditionalPodRangesConfig is the configuration for additional pod secondary ranges supporting the ClusterUpdate message.
class const AdditionalPodRangesConfigResponseContainerV1beta1({
  /// [Output only] Information for additional pod range.
  required final pulumi.Input<List<RangeInfoResponseContainerV1beta1>>
  podRangeInfo,

  /// Name for pod secondary ipv4 range which has the actual range defined ahead.
  required final pulumi.Input<List<String>> podRangeNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podRangeInfo':
          pulumi.Input.mapInputValue<
            List<RangeInfoResponseContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            podRangeInfo,
            (value) =>
                pulumi.Input.encodeList<
                  RangeInfoResponseContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podRangeNames': podRangeNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podRangeInfo: pulumi.decodeInput(
        map['podRangeInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          RangeInfoResponseContainerV1beta1.fromMap,
        ),
      ),
      podRangeNames: pulumi.decodeInput(
        map['podRangeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
