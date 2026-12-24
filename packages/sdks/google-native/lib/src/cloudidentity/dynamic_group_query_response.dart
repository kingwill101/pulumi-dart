// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a query on a resource.
class const DynamicGroupQueryResponse({
  /// Query that determines the memberships of the dynamic group. Examples: All users with at least one `organizations.department` of engineering. `user.organizations.exists(org, org.department=='engineering')` All users with at least one location that has `area` of `foo` and `building_id` of `bar`. `user.locations.exists(loc, loc.area=='foo' && loc.building_id=='bar')` All users with any variation of the name John Doe (case-insensitive queries add `equalsIgnoreCase()` to the value being queried). `user.name.value.equalsIgnoreCase('jOhn DoE')`
  required final pulumi.Input<String> query,

  /// Resource type for the Dynamic Group Query
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'query': query, 'resourceType': resourceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
