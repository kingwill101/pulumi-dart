// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class for migrate project properties.
class const MigrateProjectPropertiesResponse({
  /// Gets the last time the project summary was refreshed.
  required final pulumi.Input<String> lastSummaryRefreshedTime,

  /// Provisioning state of the migrate project.
  final pulumi.Input<String?>? provisioningState,

  /// Gets the refresh summary state.
  required final pulumi.Input<String> refreshSummaryState,

  /// Gets or sets the list of tools registered with the migrate project.
  final pulumi.Input<List<String>?>? registeredTools,

  /// Gets the summary of the migrate project.
  required final pulumi.Input<Map<String, dynamic>> summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastSummaryRefreshedTime': lastSummaryRefreshedTime,
      'provisioningState': ?provisioningState,
      'refreshSummaryState': refreshSummaryState,
      'registeredTools': ?registeredTools,
      'summary': summary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastSummaryRefreshedTime: pulumi.decodeInput(
        map['lastSummaryRefreshedTime'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      refreshSummaryState: pulumi.decodeInput(
        map['refreshSummaryState'],
        pulumi.decodeString,
      ),
      registeredTools: pulumi.decodeOptionalInput(
        map['registeredTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      summary: pulumi.decodeInput(
        map['summary'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
