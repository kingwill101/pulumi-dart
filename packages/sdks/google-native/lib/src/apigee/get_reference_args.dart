// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_reference_args_doc}
/// Arguments for getReference.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_reference_args_doc}
class const GetReferenceArgs({
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> referenceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'organizationId': organizationId,
      'referenceId': referenceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeInput(map['referenceId'], pulumi.decodeString),
    );
  }
}
