// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jsonschema_props_patch_apiextensions_k8s_io_v1beta1.dart';

/// CustomResourceValidation is a list of validation methods for CustomResources.
class const CustomResourceValidationPatchApiextensionsK8sIoV1beta1({
  /// openAPIV3Schema is the OpenAPI v3 schema to use for validation and pruning.
  final pulumi.Input<JSONSchemaPropsPatchApiextensionsK8sIoV1beta1?>?
  openAPIV3Schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'openAPIV3Schema':
          ?pulumi.Input.mapOptionalInputValue<
            JSONSchemaPropsPatchApiextensionsK8sIoV1beta1,
            Map<String, dynamic>
          >(openAPIV3Schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      openAPIV3Schema: pulumi.decodeOptionalObjectInput(
        map['openAPIV3Schema'],
        JSONSchemaPropsPatchApiextensionsK8sIoV1beta1.fromMap,
      ),
    );
  }
}
