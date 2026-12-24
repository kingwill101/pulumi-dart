// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_update_summary_args_doc}
/// The set of arguments for UpdateSummary.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_update_summary_args_doc}
class const UpdateSummaryArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// Current OEM Version.
  final pulumi.Input<String?>? currentOemVersion,

  /// Current Sbe version of the stamp.
  final pulumi.Input<String?>? currentSbeVersion,

  /// Current Solution Bundle version of the stamp.
  final pulumi.Input<String?>? currentVersion,

  /// Name of the hardware model.
  final pulumi.Input<String?>? hardwareModel,

  /// Last time the package-specific checks were run.
  final pulumi.Input<String?>? healthCheckDate,

  /// Last time the update service successfully checked for updates
  final pulumi.Input<String?>? lastChecked,

  /// Last time an update installation completed successfully.
  final pulumi.Input<String?>? lastUpdated,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// OEM family name.
  final pulumi.Input<String?>? oemFamily,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Overall update state of the stamp.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'currentOemVersion': ?currentOemVersion,
      'currentSbeVersion': ?currentSbeVersion,
      'currentVersion': ?currentVersion,
      'hardwareModel': ?hardwareModel,
      'healthCheckDate': ?healthCheckDate,
      'lastChecked': ?lastChecked,
      'lastUpdated': ?lastUpdated,
      'location': ?location,
      'oemFamily': ?oemFamily,
      'resourceGroupName': resourceGroupName,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      currentOemVersion: pulumi.decodeOptionalInput(
        map['currentOemVersion'],
        pulumi.decodeString,
      ),
      currentSbeVersion: pulumi.decodeOptionalInput(
        map['currentSbeVersion'],
        pulumi.decodeString,
      ),
      currentVersion: pulumi.decodeOptionalInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      hardwareModel: pulumi.decodeOptionalInput(
        map['hardwareModel'],
        pulumi.decodeString,
      ),
      healthCheckDate: pulumi.decodeOptionalInput(
        map['healthCheckDate'],
        pulumi.decodeString,
      ),
      lastChecked: pulumi.decodeOptionalInput(
        map['lastChecked'],
        pulumi.decodeString,
      ),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      oemFamily: pulumi.decodeOptionalInput(
        map['oemFamily'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
