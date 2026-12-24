// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganization.
class const GetOrganizationResult({
  /// Timestamp when the Organization was created. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final String? createTime,

  /// The Google for Work customer ID of the Organization.
  final String? directoryCustomerId,
  final String? domain,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Organization's current lifecycle state.
  final String? lifecycleState,

  /// The resource name of the Organization in the form `organizations/{organization_id}`.
  final String? name,

  /// The Organization ID.
  final String? orgId,
  final String? organization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'directoryCustomerId': ?directoryCustomerId,
      'domain': ?domain,
      'id': ?id,
      'lifecycleState': ?lifecycleState,
      'name': ?name,
      'orgId': ?orgId,
      'organization': ?organization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      directoryCustomerId: pulumi.decodeOptional(
        map['directoryCustomerId'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lifecycleState: pulumi.decodeOptional(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptional(map['orgId'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
    );
  }
}
