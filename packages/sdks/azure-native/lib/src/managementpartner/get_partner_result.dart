// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPartner.
class const GetPartnerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// This is the DateTime when the partner was created.
  final String? createdTime,

  /// Type of the partner
  final int? etag,

  /// Identifier of the partner
  final String? id,

  /// Name of the partner
  final String? name,

  /// This is the object id.
  final String? objectId,

  /// This is the partner id
  final String? partnerId,

  /// This is the partner name
  final String? partnerName,

  /// This is the tenant id.
  final String? tenantId,

  /// Type of resource. "Microsoft.ManagementPartner/partners"
  final String? type,

  /// This is the DateTime when the partner was updated.
  final String? updatedTime,

  /// This is the version.
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdTime': ?createdTime,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'objectId': ?objectId,
      'partnerId': ?partnerId,
      'partnerName': ?partnerName,
      'tenantId': ?tenantId,
      'type': ?type,
      'updatedTime': ?updatedTime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      partnerId: pulumi.decodeOptional(map['partnerId'], pulumi.decodeString),
      partnerName: pulumi.decodeOptional(
        map['partnerName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedTime: pulumi.decodeOptional(
        map['updatedTime'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
