// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowSourceFlowConfigSourceConnectorPropertiesSapoDataParallelismConfig({
  /// Maximum number of processes that Amazon AppFlow runs at the same time when it retrieves your data from your SAP application.
  required final pulumi.Input<int> maxPageSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxPageSize': maxPageSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPageSize: pulumi.decodeInput(map['maxPageSize'], pulumi.decodeInt),
    );
  }
}
