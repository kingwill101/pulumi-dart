import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationMarkdownProperties({
  /// (Optional)
  final pulumi.Input<String?>? backgroundColor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backgroundColor': ?backgroundColor};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeOptionalInput(
        map['backgroundColor'],
        pulumi.decodeString,
      ),
    );
  }
}
