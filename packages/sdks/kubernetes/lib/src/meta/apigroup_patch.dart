// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_version_for_discovery_patch.dart';
import 'server_address_by_client_cidrpatch.dart';

/// APIGroup contains the name, the supported versions, and the preferred version of a group.
class const APIGroupPatch({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// name is the name of the group.
  final pulumi.Input<String?>? name,

  /// preferredVersion is the version preferred by the API server, which probably is the storage version.
  final pulumi.Input<GroupVersionForDiscoveryPatch?>? preferredVersion,

  /// a map of client CIDR to server address that is serving this group. This is to help clients reach servers in the most network-efficient way possible. Clients can use the appropriate server address as per the CIDR that they match. In case of multiple matches, clients should use the longest matching CIDR. The server returns only those CIDRs that it thinks that the client can match. For example: the master will return an internal IP CIDR only, if the client reaches the server using an internal IP. Server looks at X-Forwarded-For header or X-Real-Ip header or request.RemoteAddr (in that order) to get the client IP.
  final pulumi.Input<List<ServerAddressByClientCIDRPatch>?>?
  serverAddressByClientCIDRs,

  /// versions are the versions supported in this group.
  final pulumi.Input<List<GroupVersionForDiscoveryPatch>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'name': ?name,
      'preferredVersion':
          ?pulumi.Input.mapOptionalInputValue<
            GroupVersionForDiscoveryPatch,
            Map<String, dynamic>
          >(preferredVersion, (value) => value.toMap()),
      'serverAddressByClientCIDRs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerAddressByClientCIDRPatch>,
            List<Map<String, dynamic>>
          >(
            serverAddressByClientCIDRs,
            (value) =>
                pulumi.Input.encodeList<
                  ServerAddressByClientCIDRPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'versions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupVersionForDiscoveryPatch>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  GroupVersionForDiscoveryPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      preferredVersion: pulumi.decodeOptionalObjectInput(
        map['preferredVersion'],
        GroupVersionForDiscoveryPatch.fromMap,
      ),
      serverAddressByClientCIDRs: pulumi.decodeOptionalInput(
        map['serverAddressByClientCIDRs'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerAddressByClientCIDRPatch.fromMap,
        ),
      ),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupVersionForDiscoveryPatch.fromMap,
        ),
      ),
    );
  }
}
