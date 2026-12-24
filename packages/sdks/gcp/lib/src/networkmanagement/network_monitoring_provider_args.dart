// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanagement_network_monitoring_provider_network_monitoring_provider_args_doc}
/// The set of arguments for NetworkMonitoringProvider.
/// {@endtemplate}
/// {@macro pulumi_networkmanagement_network_monitoring_provider_network_monitoring_provider_args_doc}
class const NetworkMonitoringProviderArgs({
  /// The deletion policy for the Network Monitoring Provider.
  /// Setting `deletionPolicy = "FORCE"` forces the deletion of all nested resources
  /// (MonitoringPoints, NetworkPaths, WebPaths) belonging to this provider on deletion.
  final pulumi.Input<String?>? deletionPolicy,

  /// The location of the Network Monitoring Provider. Currently only `global` is supported.
  required final pulumi.Input<String> location,

  /// The ID to use for the Network Monitoring Provider. This will become the last
  /// component of the provider's resource name.
  required final pulumi.Input<String> networkMonitoringProviderId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The type of the Network Monitoring Provider.
  /// Currently only `EXTERNAL` is supported.
  required final pulumi.Input<String> providerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'networkMonitoringProviderId': networkMonitoringProviderId,
      'project': ?project,
      'providerType': providerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      networkMonitoringProviderId: pulumi.decodeInput(
        map['networkMonitoringProviderId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
    );
  }
}
