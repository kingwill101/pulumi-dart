// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardSourceEntitySourceTemplateDataSetReference({
  /// Dataset ARN.
  required final pulumi.Input<String> dataSetArn,

  /// Dataset placeholder.
  required final pulumi.Input<String> dataSetPlaceholder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSetArn': dataSetArn,
      'dataSetPlaceholder': dataSetPlaceholder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSetArn: pulumi.decodeInput(map['dataSetArn'], pulumi.decodeString),
      dataSetPlaceholder: pulumi.decodeInput(
        map['dataSetPlaceholder'],
        pulumi.decodeString,
      ),
    );
  }
}
