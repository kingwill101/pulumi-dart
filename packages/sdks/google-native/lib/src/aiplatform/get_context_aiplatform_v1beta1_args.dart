// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_get_context_aiplatform_v1beta1_args_doc}
/// Arguments for getContext.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_get_context_aiplatform_v1beta1_args_doc}
class const GetContextAiplatformV1beta1Args({
  required final pulumi.Input<String> contextId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> metadataStoreId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextId': contextId,
      'location': location,
      'metadataStoreId': metadataStoreId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextId: pulumi.decodeInput(map['contextId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      metadataStoreId: pulumi.decodeInput(
        map['metadataStoreId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
