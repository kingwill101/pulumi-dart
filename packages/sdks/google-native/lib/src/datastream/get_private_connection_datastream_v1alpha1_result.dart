// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_response_datastream_v1alpha1.dart';
import 'vpc_peering_config_response_datastream_v1alpha1.dart';

/// Result data returned by getPrivateConnection.
class const GetPrivateConnectionDatastreamV1alpha1Result({
  /// The create time of the resource.
  final String? createTime,

  /// Display name.
  final String? displayName,

  /// In case of error, the details of the error in a user-friendly format.
  final ErrorResponseDatastreamV1alpha1? error,

  /// Labels.
  final Map<String, String>? labels,

  /// The resource's name.
  final String? name,

  /// The state of the Private Connection.
  final String? state,

  /// The update time of the resource.
  final String? updateTime,

  /// VPC Peering Config
  final VpcPeeringConfigResponseDatastreamV1alpha1? vpcPeeringConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'error': ?error?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'state': ?state,
      'updateTime': ?updateTime,
      'vpcPeeringConfig': ?vpcPeeringConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        ErrorResponseDatastreamV1alpha1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vpcPeeringConfig: pulumi.decodeNullableObject(
        map['vpcPeeringConfig'],
        VpcPeeringConfigResponseDatastreamV1alpha1.fromMap,
      ),
    );
  }
}
