// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_get_execution_aiplatform_v1beta1_args_doc}
/// Arguments for getExecution.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_get_execution_aiplatform_v1beta1_args_doc}
class const GetExecutionAiplatformV1beta1Args({
  required final pulumi.Input<String> executionId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> metadataStoreId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionId': executionId,
      'location': location,
      'metadataStoreId': metadataStoreId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionId: pulumi.decodeInput(map['executionId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      metadataStoreId: pulumi.decodeInput(
        map['metadataStoreId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
