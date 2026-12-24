// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkMonitoringProvider resources.
class const NetworkMonitoringProviderState({
  /// The time the Network Monitoring Provider was created.
  final pulumi.Input<String?>? createTime,

  /// The deletion policy for the Network Monitoring Provider.
  /// Setting `deletionPolicy = "FORCE"` forces the deletion of all nested resources
  /// (MonitoringPoints, NetworkPaths, WebPaths) belonging to this provider on deletion.
  final pulumi.Input<String?>? deletionPolicy,

  /// The list of error messages detected for the Network Monitoring Provider.
  final pulumi.Input<List<String>?>? errors,

  /// The location of the Network Monitoring Provider. Currently only `global` is supported.
  final pulumi.Input<String?>? location,

  /// The full resource name of the Network Monitoring Provider, in the format
  /// `projects/{project}/locations/{location}/networkMonitoringProviders/{id}`.
  final pulumi.Input<String?>? name,

  /// The ID to use for the Network Monitoring Provider. This will become the last
  /// component of the provider's resource name.
  final pulumi.Input<String?>? networkMonitoringProviderId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The type of the Network Monitoring Provider.
  /// Currently only `EXTERNAL` is supported.
  final pulumi.Input<String?>? providerType,

  /// Link to the provider's UI.
  final pulumi.Input<String?>? providerUri,

  /// The current state of the Network Monitoring Provider.
  final pulumi.Input<String?>? state,

  /// The time the Network Monitoring Provider was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'errors': ?errors,
      'location': ?location,
      'name': ?name,
      'networkMonitoringProviderId': ?networkMonitoringProviderId,
      'project': ?project,
      'providerType': ?providerType,
      'providerUri': ?providerUri,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkMonitoringProviderId: pulumi.decodeOptionalInput(
        map['networkMonitoringProviderId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      providerUri: pulumi.decodeOptionalInput(
        map['providerUri'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
