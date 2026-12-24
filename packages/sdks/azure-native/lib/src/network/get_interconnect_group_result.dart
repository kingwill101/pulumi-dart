// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subgroup_profile_response.dart';
import 'subgroup_response.dart';

/// Result data returned by getInterconnectGroup.
class const GetInterconnectGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the interconnect group resource.
  final String? provisioningState,

  /// The resource GUID property of the interconnect group resource.
  final String? resourceGuid,

  /// Scope of interconnect group resource.
  final String? scope,

  /// The subgroup profile of the interconnect group resource.
  final SubgroupProfileResponse? subgroupProfile,

  /// A list of subgroups of the interconnect group.
  final List<SubgroupResponse>? subgroups,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'scope': ?scope,
      'subgroupProfile': ?subgroupProfile?.toMap(),
      'subgroups': ?switch (subgroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubgroupResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      subgroupProfile: pulumi.decodeNullableObject(
        map['subgroupProfile'],
        SubgroupProfileResponse.fromMap,
      ),
      subgroups: pulumi.decodeOptional(
        map['subgroups'],
        (value) => pulumi.decodeObjectList(value, SubgroupResponse.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
