// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_network_response.dart';

/// Result data returned by getVmwareEngineNetwork.
class const GetVmwareEngineNetworkResult({
  /// Creation time of this resource.
  final String? createTime,

  /// User-provided description for this VMware Engine network.
  final String? description,

  /// Checksum that may be sent on update and delete requests to ensure that the user-provided value is up to date before the server processes a request. The server computes checksums based on the value of other fields in the request.
  final String? etag,

  /// The resource name of the VMware Engine network. Resource names are schemeless URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names. For example: `projects/my-project/locations/global/vmwareEngineNetworks/my-network`
  final String? name,

  /// State of the VMware Engine network.
  final String? state,

  /// VMware Engine network type.
  final String? type,

  /// System-generated unique identifier for the resource.
  final String? uid,

  /// Last update time of this resource.
  final String? updateTime,

  /// VMware Engine service VPC networks that provide connectivity from a private cloud to customer projects, the internet, and other Google Cloud services.
  final List<VpcNetworkResponse>? vpcNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'name': ?name,
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'vpcNetworks': ?switch (vpcNetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VpcNetworkResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vpcNetworks: pulumi.decodeOptional(
        map['vpcNetworks'],
        (value) => pulumi.decodeObjectList(value, VpcNetworkResponse.fromMap),
      ),
    );
  }
}
