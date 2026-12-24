// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties_response.dart';
import 'run_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTaskRun.
class const GetTaskRunResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// How the run should be forced to rerun even if the run request configuration has not changed
  final String? forceUpdateTag,

  /// The resource ID.
  final String? id,

  /// Identity for the resource.
  final IdentityPropertiesResponse? identity,

  /// The location of the resource
  final String? location,

  /// The name of the resource.
  final String? name,

  /// The provisioning state of this task run
  final String? provisioningState,

  /// The request (parameters) for the run
  final dynamic runRequest,

  /// The result of this task run
  final RunResponse? runResult,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'forceUpdateTag': ?forceUpdateTag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'runRequest': ?runRequest,
      'runResult': ?runResult?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      forceUpdateTag: pulumi.decodeOptional(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runRequest: pulumi.decodeOptional(map['runRequest'], (value) => value),
      runResult: pulumi.decodeNullableObject(
        map['runResult'],
        RunResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
