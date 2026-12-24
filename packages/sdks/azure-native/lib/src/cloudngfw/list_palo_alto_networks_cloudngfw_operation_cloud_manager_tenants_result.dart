// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listPaloAltoNetworksCloudngfwOperationCloudManagerTenants.
class const ListPaloAltoNetworksCloudngfwOperationCloudManagerTenantsResult({
  /// List of Cloud Manager Tenants
  final List<String>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
