// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationColumnDef({
  /// (Optional)
  final pulumi.Input<String?>? field,

  /// (Optional)
  final pulumi.Input<String?>? header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': ?field, 'header': ?header};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      header: pulumi.decodeOptionalInput(map['header'], pulumi.decodeString),
    );
  }
}
