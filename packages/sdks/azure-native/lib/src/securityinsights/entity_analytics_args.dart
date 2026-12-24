// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_entity_analytics_args_doc}
/// The set of arguments for EntityAnalytics.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_entity_analytics_args_doc}
class const EntityAnalyticsArgs({
  /// The relevant entity providers that are synced
  final pulumi.Input<List<dynamic>?>? entityProviders,

  /// The kind of the setting
  /// Expected value is 'EntityAnalytics'.
  required final pulumi.Input<String> kind,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The setting name. Supports - Anomalies, EyesOn, EntityAnalytics, Ueba
  final pulumi.Input<String?>? settingsName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityProviders': ?entityProviders,
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'settingsName': ?settingsName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityProviders: pulumi.decodeOptionalInput(
        map['entityProviders'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      settingsName: pulumi.decodeOptionalInput(
        map['settingsName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
