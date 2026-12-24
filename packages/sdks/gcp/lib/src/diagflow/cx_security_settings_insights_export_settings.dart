// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxSecuritySettingsInsightsExportSettings({
  /// If enabled, we will automatically exports conversations to Insights and Insights runs its analyzers.
  required final pulumi.Input<bool> enableInsightsExport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableInsightsExport': enableInsightsExport};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInsightsExport: pulumi.decodeInput(
        map['enableInsightsExport'],
        pulumi.decodeBool,
      ),
    );
  }
}
