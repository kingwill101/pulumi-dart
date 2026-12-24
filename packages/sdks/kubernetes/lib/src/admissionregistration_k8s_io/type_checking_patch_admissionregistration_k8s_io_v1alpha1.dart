// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expression_warning_patch_admissionregistration_k8s_io_v1alpha1.dart';

/// TypeChecking contains results of type checking the expressions in the ValidatingAdmissionPolicy
class const TypeCheckingPatchAdmissionregistrationK8sIoV1alpha1({
  /// The type checking warnings for each expression.
  final pulumi.Input<
    List<ExpressionWarningPatchAdmissionregistrationK8sIoV1alpha1>?
  >?
  expressionWarnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressionWarnings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressionWarningPatchAdmissionregistrationK8sIoV1alpha1>,
            List<Map<String, dynamic>>
          >(
            expressionWarnings,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressionWarningPatchAdmissionregistrationK8sIoV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressionWarnings: pulumi.decodeOptionalInput(
        map['expressionWarnings'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressionWarningPatchAdmissionregistrationK8sIoV1alpha1.fromMap,
        ),
      ),
    );
  }
}
