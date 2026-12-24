// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates which analysis completed successfully. Multiple types of analysis can be performed on a single resource.
class const AnalysisCompletedResponseContaineranalysisV1alpha1({
  /// type of analysis that were completed on a resource.
  required final pulumi.Input<List<String>> analysisType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'analysisType': analysisType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisType: pulumi.decodeInput(
        map['analysisType'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
