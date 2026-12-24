// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of Application Insights
class const AppInsightsConfigurationResponse({
  /// Application Insights connection string
  final pulumi.Input<String?>? connectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectionString': ?connectionString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
    );
  }
}
