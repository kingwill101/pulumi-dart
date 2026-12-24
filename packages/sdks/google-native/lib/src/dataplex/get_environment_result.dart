// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_environment_endpoints_response.dart';
import 'google_cloud_dataplex_v1_environment_infrastructure_spec_response.dart';
import 'google_cloud_dataplex_v1_environment_session_spec_response.dart';
import 'google_cloud_dataplex_v1_environment_session_status_response.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  /// Environment creation time.
  final String? createTime,

  /// Optional. Description of the environment.
  final String? description,

  /// Optional. User friendly display name.
  final String? displayName,

  /// URI Endpoints to access sessions associated with the Environment.
  final GoogleCloudDataplexV1EnvironmentEndpointsResponse? endpoints,

  /// Infrastructure specification for the Environment.
  final GoogleCloudDataplexV1EnvironmentInfrastructureSpecResponse?
  infrastructureSpec,

  /// Optional. User defined labels for the environment.
  final Map<String, String>? labels,

  /// The relative resource name of the environment, of the form: projects/{project_id}/locations/{location_id}/lakes/{lake_id}/environment/{environment_id}
  final String? name,

  /// Optional. Configuration for sessions created for this environment.
  final GoogleCloudDataplexV1EnvironmentSessionSpecResponse? sessionSpec,

  /// Status of sessions created for this environment.
  final GoogleCloudDataplexV1EnvironmentSessionStatusResponse? sessionStatus,

  /// Current state of the environment.
  final String? state,

  /// System generated globally unique ID for the environment. This ID will be different if the environment is deleted and re-created with the same name.
  final String? uid,

  /// The time when the environment was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'endpoints': ?endpoints?.toMap(),
      'infrastructureSpec': ?infrastructureSpec?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'sessionSpec': ?sessionSpec?.toMap(),
      'sessionStatus': ?sessionStatus?.toMap(),
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeNullableObject(
        map['endpoints'],
        GoogleCloudDataplexV1EnvironmentEndpointsResponse.fromMap,
      ),
      infrastructureSpec: pulumi.decodeNullableObject(
        map['infrastructureSpec'],
        GoogleCloudDataplexV1EnvironmentInfrastructureSpecResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sessionSpec: pulumi.decodeNullableObject(
        map['sessionSpec'],
        GoogleCloudDataplexV1EnvironmentSessionSpecResponse.fromMap,
      ),
      sessionStatus: pulumi.decodeNullableObject(
        map['sessionStatus'],
        GoogleCloudDataplexV1EnvironmentSessionStatusResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
