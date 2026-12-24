// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// details of of the impact for which insight has been generated.
class const ImpactDetailsResponse({
  /// Time at which impact was ended according to reported impact.
  final pulumi.Input<String?>? endTime,

  /// Azure Id of the impact.
  required final pulumi.Input<String> impactId,

  /// List of impacted Azure resources.
  required final pulumi.Input<String> impactedResourceId,

  /// Time at which impact was started according to reported impact.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'impactId': impactId,
      'impactedResourceId': impactedResourceId,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      impactId: pulumi.decodeInput(map['impactId'], pulumi.decodeString),
      impactedResourceId: pulumi.decodeInput(
        map['impactedResourceId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
