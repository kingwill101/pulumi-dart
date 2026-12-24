// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MonitorSsoConfiguration resources.
class const MonitorSsoConfigurationState({
  /// The Datadog Monitor Id which should be used for this Datadog Monitor SSO Configuration. Changing this forces a new Datadog Monitor SSO Configuration to be created.
  final pulumi.Input<String?>? datadogMonitorId,

  /// The application Id to perform SSO operation.
  final pulumi.Input<String?>? enterpriseApplicationId,

  /// The SingleSignOn URL to login to Datadog org.
  final pulumi.Input<String?>? loginUrl,

  /// The name of the SingleSignOn configuration. Defaults to `default`.
  final pulumi.Input<String?>? name,

  /// The state of SingleSignOn configuration. Possible values are `Enable`, `Disable`, `Initial` and `Existing`.
  final pulumi.Input<String?>? singleSignOn,
  final pulumi.Input<String?>? singleSignOnEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadogMonitorId': ?datadogMonitorId,
      'enterpriseApplicationId': ?enterpriseApplicationId,
      'loginUrl': ?loginUrl,
      'name': ?name,
      'singleSignOn': ?singleSignOn,
      'singleSignOnEnabled': ?singleSignOnEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadogMonitorId: pulumi.decodeOptionalInput(
        map['datadogMonitorId'],
        pulumi.decodeString,
      ),
      enterpriseApplicationId: pulumi.decodeOptionalInput(
        map['enterpriseApplicationId'],
        pulumi.decodeString,
      ),
      loginUrl: pulumi.decodeOptionalInput(
        map['loginUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      singleSignOn: pulumi.decodeOptionalInput(
        map['singleSignOn'],
        pulumi.decodeString,
      ),
      singleSignOnEnabled: pulumi.decodeOptionalInput(
        map['singleSignOnEnabled'],
        pulumi.decodeString,
      ),
    );
  }
}
