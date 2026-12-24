// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_grafana_identity.dart';

/// {@template pulumi_dashboard_get_grafana_get_grafana_args_doc}
/// Arguments for getGrafana.
/// {@endtemplate}
/// {@macro pulumi_dashboard_get_grafana_get_grafana_args_doc}
class const GetGrafanaArgs({
  /// The managed identity of the grafana resource.
  final pulumi.Input<GetGrafanaIdentity?>? identity,

  /// Name of the grafana dashboard.
  required final pulumi.Input<String> name,

  /// Name of the resource group where resource belongs to.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            GetGrafanaIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        GetGrafanaIdentity.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
