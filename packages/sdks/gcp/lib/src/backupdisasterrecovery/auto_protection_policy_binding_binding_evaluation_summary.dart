// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoProtectionPolicyBindingBindingEvaluationSummary({
  /// (Output)
  /// The number of matching resources whose protection failed during the last job run.
  final pulumi.Input<String?>? failedResourceCount,

  /// (Output)
  /// The number of resources that currently match the policy's criteria.
  final pulumi.Input<String?>? matchingResourceCount,

  /// (Output)
  /// The number of matching resources that are successfully protected.
  final pulumi.Input<String?>? protectedResourceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedResourceCount': ?failedResourceCount,
      'matchingResourceCount': ?matchingResourceCount,
      'protectedResourceCount': ?protectedResourceCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedResourceCount: pulumi.decodeOptionalInput(
        map['failedResourceCount'],
        pulumi.decodeString,
      ),
      matchingResourceCount: pulumi.decodeOptionalInput(
        map['matchingResourceCount'],
        pulumi.decodeString,
      ),
      protectedResourceCount: pulumi.decodeOptionalInput(
        map['protectedResourceCount'],
        pulumi.decodeString,
      ),
    );
  }
}
