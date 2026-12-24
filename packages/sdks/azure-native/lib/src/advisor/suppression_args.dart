// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_advisor_suppression_args_doc}
/// The set of arguments for Suppression.
/// {@endtemplate}
/// {@macro pulumi_advisor_suppression_args_doc}
class const SuppressionArgs({
  /// The name of the suppression.
  final pulumi.Input<String?>? name,

  /// The recommendation ID.
  required final pulumi.Input<String> recommendationId,

  /// The fully qualified Azure Resource Manager identifier of the resource to which the recommendation applies.
  required final pulumi.Input<String> resourceUri,

  /// The GUID of the suppression.
  final pulumi.Input<String?>? suppressionId,

  /// The duration for which the suppression is valid.
  final pulumi.Input<String?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'recommendationId': recommendationId,
      'resourceUri': resourceUri,
      'suppressionId': ?suppressionId,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recommendationId: pulumi.decodeInput(
        map['recommendationId'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      suppressionId: pulumi.decodeOptionalInput(
        map['suppressionId'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
    );
  }
}
