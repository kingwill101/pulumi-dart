// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application Insights Configuration
class const ApplicationInsightsConfigurationResponse({
  /// The Application ID for the Application Insights resource
  final pulumi.Input<String?>? appId,

  /// The connection string for the Application Insights resource
  final pulumi.Input<String?>? connectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'connectionString': ?connectionString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
    );
  }
}
