// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datadog_monitor_sso_configuration_monitor_sso_configuration_args_doc}
/// The set of arguments for MonitorSsoConfiguration.
/// {@endtemplate}
/// {@macro pulumi_datadog_monitor_sso_configuration_monitor_sso_configuration_args_doc}
class const MonitorSsoConfigurationArgs({
  /// The Datadog Monitor Id which should be used for this Datadog Monitor SSO Configuration. Changing this forces a new Datadog Monitor SSO Configuration to be created.
  required final pulumi.Input<String> datadogMonitorId,

  /// The application Id to perform SSO operation.
  required final pulumi.Input<String> enterpriseApplicationId,

  /// The name of the SingleSignOn configuration. Defaults to `default`.
  final pulumi.Input<String?>? name,

  /// The state of SingleSignOn configuration. Possible values are `Enable`, `Disable`, `Initial` and `Existing`.
  final pulumi.Input<String?>? singleSignOn,
  final pulumi.Input<String?>? singleSignOnEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadogMonitorId': datadogMonitorId,
      'enterpriseApplicationId': enterpriseApplicationId,
      'name': ?name,
      'singleSignOn': ?singleSignOn,
      'singleSignOnEnabled': ?singleSignOnEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadogMonitorId: pulumi.decodeInput(
        map['datadogMonitorId'],
        pulumi.decodeString,
      ),
      enterpriseApplicationId: pulumi.decodeInput(
        map['enterpriseApplicationId'],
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
