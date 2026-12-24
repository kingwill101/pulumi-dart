// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_connector_args_doc}
class const ConnectorArgs({
  /// Connector Name.
  final pulumi.Input<String?>? connectorName,

  /// Credentials authentication key (eg AWS ARN)
  final pulumi.Input<String?>? credentialsKey,

  /// Credentials secret (eg AWS ExternalId)
  final pulumi.Input<String?>? credentialsSecret,

  /// Connector DisplayName (defaults to Name)
  final pulumi.Input<String?>? displayName,

  /// Connector kind (eg aws)
  final pulumi.Input<String?>? kind,

  /// Connector location
  final pulumi.Input<String?>? location,

  /// Identifying source report. (For AWS this is a CUR report name, defined with Daily and with Resources)
  final pulumi.Input<String?>? reportId,

  /// Azure Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Connector status
  final pulumi.Input<dynamic>? status,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorName': ?connectorName,
      'credentialsKey': ?credentialsKey,
      'credentialsSecret': ?credentialsSecret,
      'displayName': ?displayName,
      'kind': ?kind,
      'location': ?location,
      'reportId': ?reportId,
      'resourceGroupName': resourceGroupName,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      credentialsKey: pulumi.decodeOptionalInput(
        map['credentialsKey'],
        pulumi.decodeString,
      ),
      credentialsSecret: pulumi.decodeOptionalInput(
        map['credentialsSecret'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      reportId: pulumi.decodeOptionalInput(
        map['reportId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
