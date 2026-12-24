// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec.dart';

/// Result data returned by getVirtualGateway.
class const GetVirtualGatewayResult({
  /// ARN of the virtual gateway.
  final String? arn,

  /// Creation date of the virtual gateway.
  final String? createdDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Last update date of the virtual gateway.
  final String? lastUpdatedDate,
  final String? meshName,

  /// AWS account ID of the service mesh's owner.
  final String? meshOwner,
  final String? name,
  final String? region,

  /// Resource owner's AWS account ID.
  final String? resourceOwner,

  /// Virtual gateway specification. See the `aws.appmesh.VirtualGateway` resource for details.
  final List<GetVirtualGatewaySpec>? specs,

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
          pulumi.Input.encodeList<GetVirtualGatewaySpec, Map<String, dynamic>>(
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
        (value) =>
            pulumi.decodeObjectList(value, GetVirtualGatewaySpec.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
