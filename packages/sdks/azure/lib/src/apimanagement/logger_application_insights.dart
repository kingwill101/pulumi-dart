// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoggerApplicationInsights({
  /// The connection string of Application Insights.
  final pulumi.Input<String?>? connectionString,

  /// The Client Id of the User Assigned Identity, or `SystemAssigned` to use the System Assigned Identity, that has the "Monitoring Metrics Publisher" role on the target Application Insights resource. Requires `connectionString` to be set. Cannot be used with `instrumentationKey`.
  ///
  /// &gt; **Note:** Either `connectionString` or `instrumentationKey` have to be specified.
  ///
  /// &gt; **Note:** `identityClientId` enables AAD-based ingestion to Application Insights using a Managed Identity on the API Management Service and is required when local authentication is disabled on the Application Insights resource. Set it to the Client Id of a User Assigned Identity, or to `SystemAssigned` to use the System Assigned Identity.
  final pulumi.Input<String?>? identityClientId,

  /// The instrumentation key used to push data to Application Insights.
  final pulumi.Input<String?>? instrumentationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'identityClientId': ?identityClientId,
      'instrumentationKey': ?instrumentationKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      instrumentationKey: pulumi.decodeOptionalInput(
        map['instrumentationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
