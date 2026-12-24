// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The blob service properties for Last access time based tracking policy.
class const LastAccessTimeTrackingPolicyResponse({
  /// An array of predefined supported blob types. Only blockBlob is the supported value. This field is currently read only
  final pulumi.Input<List<String>?>? blobType,

  /// When set to true last access time based tracking is enabled.
  required final pulumi.Input<bool> enable,

  /// Name of the policy. The valid value is AccessTimeTracking. This field is currently read only
  final pulumi.Input<String?>? name,

  /// The field specifies blob object tracking granularity in days, typically how often the blob object should be tracked.This field is currently read only with value as 1
  final pulumi.Input<int?>? trackingGranularityInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobType': ?blobType,
      'enable': enable,
      'name': ?name,
      'trackingGranularityInDays': ?trackingGranularityInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobType: pulumi.decodeOptionalInput(
        map['blobType'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      trackingGranularityInDays: pulumi.decodeOptionalInput(
        map['trackingGranularityInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
