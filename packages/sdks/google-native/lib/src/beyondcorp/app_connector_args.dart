// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_appconnectors_v1_app_connector_principal_info.dart';
import 'google_cloud_beyondcorp_appconnectors_v1_resource_info.dart';

/// {@template pulumi_beyondcorp_v1_app_connector_args_doc}
/// The set of arguments for AppConnector.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1_app_connector_args_doc}
class const AppConnectorArgs({
  /// Optional. User-settable AppConnector resource ID. * Must start with a letter. * Must contain between 4-63 characters from `/a-z-/`. * Must end with a number or a letter.
  final pulumi.Input<String?>? appConnectorId,

  /// Optional. An arbitrary user-provided name for the AppConnector. Cannot exceed 64 characters.
  final pulumi.Input<String?>? displayName,

  /// Optional. Resource labels to represent user provided metadata.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Unique resource name of the AppConnector. The name is ignored when creating a AppConnector.
  final pulumi.Input<String?>? name,

  /// Principal information about the Identity of the AppConnector.
  required final pulumi.Input<
    GoogleCloudBeyondcorpAppconnectorsV1AppConnectorPrincipalInfo
  >
  principalInfo,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Optional. Resource info of the connector.
  final pulumi.Input<GoogleCloudBeyondcorpAppconnectorsV1ResourceInfo?>?
  resourceInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appConnectorId': ?appConnectorId,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'principalInfo':
          pulumi.Input.mapInputValue<
            GoogleCloudBeyondcorpAppconnectorsV1AppConnectorPrincipalInfo,
            Map<String, dynamic>
          >(principalInfo, (value) => value.toMap()),
      'project': ?project,
      'requestId': ?requestId,
      'resourceInfo':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudBeyondcorpAppconnectorsV1ResourceInfo,
            Map<String, dynamic>
          >(resourceInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appConnectorId: pulumi.decodeOptionalInput(
        map['appConnectorId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principalInfo: pulumi.decodeObjectInput(
        map['principalInfo'],
        GoogleCloudBeyondcorpAppconnectorsV1AppConnectorPrincipalInfo.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      resourceInfo: pulumi.decodeOptionalObjectInput(
        map['resourceInfo'],
        GoogleCloudBeyondcorpAppconnectorsV1ResourceInfo.fromMap,
      ),
    );
  }
}
