// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'target_endpoint_response.dart';

/// Result data returned by getAFDTargetGroup.
class const GetAFDTargetGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final String? deploymentStatus,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Provisioning status
  final String? provisioningState,

  /// Read only system data
  final SystemDataResponse? systemData,

  /// TargetEndpoint list referenced by this target group.
  final List<TargetEndpointResponse>? targetEndpoints,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deploymentStatus': ?deploymentStatus,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'targetEndpoints': ?switch (targetEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TargetEndpointResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetEndpoints: pulumi.decodeOptional(
        map['targetEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, TargetEndpointResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
