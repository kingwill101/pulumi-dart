// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LimitRangeItem defines a min/max usage limit for any resource that matches on kind.
class const LimitRangeItemPatch({
  /// Default resource requirement limit value by resource name if resource limit is omitted.
  final pulumi.Input<Map<String, String>?>? default_,

  /// DefaultRequest is the default resource requirement request value by resource name if resource request is omitted.
  final pulumi.Input<Map<String, String>?>? defaultRequest,

  /// Max usage constraints on this kind by resource name.
  final pulumi.Input<Map<String, String>?>? max,

  /// MaxLimitRequestRatio if specified, the named resource must have a request and limit that are both non-zero where limit divided by request is less than or equal to the enumerated value; this represents the max burst for the named resource.
  final pulumi.Input<Map<String, String>?>? maxLimitRequestRatio,

  /// Min usage constraints on this kind by resource name.
  final pulumi.Input<Map<String, String>?>? min,

  /// Type of resource that this limit applies to.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'defaultRequest': ?defaultRequest,
      'max': ?max,
      'maxLimitRequestRatio': ?maxLimitRequestRatio,
      'min': ?min,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(
        map['default'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultRequest: pulumi.decodeOptionalInput(
        map['defaultRequest'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      max: pulumi.decodeOptionalInput(
        map['max'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxLimitRequestRatio: pulumi.decodeOptionalInput(
        map['maxLimitRequestRatio'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      min: pulumi.decodeOptionalInput(
        map['min'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
