// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expression_warning_admissionregistration_k8s_io_v1beta1.dart';

/// TypeChecking contains results of type checking the expressions in the ValidatingAdmissionPolicy
class const TypeCheckingAdmissionregistrationK8sIoV1beta1({
  /// The type checking warnings for each expression.
  final pulumi.Input<List<ExpressionWarningAdmissionregistrationK8sIoV1beta1>?>?
  expressionWarnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressionWarnings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressionWarningAdmissionregistrationK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            expressionWarnings,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressionWarningAdmissionregistrationK8sIoV1beta1,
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
          ExpressionWarningAdmissionregistrationK8sIoV1beta1.fromMap,
        ),
      ),
    );
  }
}
