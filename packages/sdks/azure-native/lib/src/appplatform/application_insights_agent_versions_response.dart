// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application Insights agent versions properties payload
class const ApplicationInsightsAgentVersionsResponse({
  /// Indicates the version of application insight java agent
  required final pulumi.Input<String> java,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'java': java};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(java: pulumi.decodeInput(map['java'], pulumi.decodeString));
  }
}
