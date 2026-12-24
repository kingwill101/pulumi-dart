// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_router_spec.dart';

/// Result data returned by getVirtualRouter.
class const GetVirtualRouterResult({
  /// ARN of the virtual router.
  final String? arn,

  /// Creation date of the virtual router.
  final String? createdDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Last update date of the virtual router.
  final String? lastUpdatedDate,
  final String? meshName,
  final String? meshOwner,
  final String? name,
  final String? region,

  /// Resource owner's AWS account ID.
  final String? resourceOwner,

  /// Virtual routers specification. See the `aws.appmesh.VirtualRouter` resource for details.
  final List<GetVirtualRouterSpec>? specs,

  /// Map of tags.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdDate': ?createdDate,
      'id': ?id,
      'lastUpdatedDate': ?lastUpdatedDate,
      'meshName': ?meshName,
      'meshOwner': ?meshOwner,
      'name': ?name,
      'region': ?region,
      'resourceOwner': ?resourceOwner,
      'specs': ?switch (specs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVirtualRouterSpec, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedDate: pulumi.decodeOptional(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      meshName: pulumi.decodeOptional(map['meshName'], pulumi.decodeString),
      meshOwner: pulumi.decodeOptional(map['meshOwner'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceOwner: pulumi.decodeOptional(
        map['resourceOwner'],
        pulumi.decodeString,
      ),
      specs: pulumi.decodeOptional(
        map['specs'],
        (value) => pulumi.decodeObjectList(value, GetVirtualRouterSpec.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
