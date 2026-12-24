// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_advisor_get_suppression_args_doc}
/// Arguments for getSuppression.
/// {@endtemplate}
/// {@macro pulumi_advisor_get_suppression_args_doc}
class const GetSuppressionArgs({
  /// The name of the suppression.
  required final pulumi.Input<String> name,

  /// The recommendation ID.
  required final pulumi.Input<String> recommendationId,

  /// The fully qualified Azure Resource Manager identifier of the resource to which the recommendation applies.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'recommendationId': recommendationId,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recommendationId: pulumi.decodeInput(
        map['recommendationId'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
