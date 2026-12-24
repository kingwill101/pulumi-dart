// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSOrganization({
  /// The Google for Work customer ID of the Organization.
  required final pulumi.Input<String> directoryCustomerId,

  /// A human-readable string that refers to the Organization in the Google Cloud console. The string will be set to the primary domain (for example, `"google.com"`) of the G Suite customer that owns the organization.
  required final pulumi.Input<String> displayName,

  /// The Organization's current lifecycle state.
  required final pulumi.Input<String> lifecycleState,

  /// The resource name of the Organization in the form `organizations/{organization_id}`.
  required final pulumi.Input<String> name,

  /// The Organization ID.
  required final pulumi.Input<String> orgId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryCustomerId': directoryCustomerId,
      'displayName': displayName,
      'lifecycleState': lifecycleState,
      'name': name,
      'orgId': orgId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryCustomerId: pulumi.decodeInput(
        map['directoryCustomerId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      lifecycleState: pulumi.decodeInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
    );
  }
}
