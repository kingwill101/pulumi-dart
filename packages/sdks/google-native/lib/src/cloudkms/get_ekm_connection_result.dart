// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_resolver_response.dart';

/// Result data returned by getEkmConnection.
class const GetEkmConnectionResult({
  /// The time at which the EkmConnection was created.
  final String? createTime,

  /// Optional. Identifies the EKM Crypto Space that this EkmConnection maps to. Note: This field is required if KeyManagementMode is CLOUD_KMS.
  final String? cryptoSpacePath,

  /// Optional. Etag of the currently stored EkmConnection.
  final String? etag,

  /// Optional. Describes who can perform control plane operations on the EKM. If unset, this defaults to MANUAL.
  final String? keyManagementMode,

  /// The resource name for the EkmConnection in the format `projects/*/locations/*/ekmConnections/*`.
  final String? name,

  /// A list of ServiceResolvers where the EKM can be reached. There should be one ServiceResolver per EKM replica. Currently, only a single ServiceResolver is supported.
  final List<ServiceResolverResponse>? serviceResolvers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'cryptoSpacePath': ?cryptoSpacePath,
      'etag': ?etag,
      'keyManagementMode': ?keyManagementMode,
      'name': ?name,
      'serviceResolvers': ?switch (serviceResolvers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServiceResolverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      cryptoSpacePath: pulumi.decodeOptional(
        map['cryptoSpacePath'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      keyManagementMode: pulumi.decodeOptional(
        map['keyManagementMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceResolvers: pulumi.decodeOptional(
        map['serviceResolvers'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceResolverResponse.fromMap),
      ),
    );
  }
}
