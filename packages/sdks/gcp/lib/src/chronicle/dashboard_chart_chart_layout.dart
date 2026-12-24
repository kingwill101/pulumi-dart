// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartChartLayout({
  /// (Required)
  required final pulumi.Input<int> spanX,

  /// (Required)
  required final pulumi.Input<int> spanY,

  /// (Optional)
  final pulumi.Input<int?>? startX,

  /// (Optional)
  final pulumi.Input<int?>? startY,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'spanX': spanX,
      'spanY': spanY,
      'startX': ?startX,
      'startY': ?startY,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spanX: pulumi.decodeInput(map['spanX'], pulumi.decodeInt),
      spanY: pulumi.decodeInput(map['spanY'], pulumi.decodeInt),
      startX: pulumi.decodeOptionalInput(map['startX'], pulumi.decodeInt),
      startY: pulumi.decodeOptionalInput(map['startY'], pulumi.decodeInt),
    );
  }
}
