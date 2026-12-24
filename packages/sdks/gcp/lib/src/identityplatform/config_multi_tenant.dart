// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigMultiTenant({
  /// Whether this project can have tenants or not.
  final pulumi.Input<bool?>? allowTenants,

  /// The default cloud parent org or folder that the tenant project should be created under.
  /// The parent resource name should be in the format of "/", such as "folders/123" or "organizations/456".
  /// If the value is not set, the tenant will be created under the same organization or folder as the agent project.
  final pulumi.Input<String?>? defaultTenantLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowTenants': ?allowTenants,
      'defaultTenantLocation': ?defaultTenantLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowTenants: pulumi.decodeOptionalInput(
        map['allowTenants'],
        pulumi.decodeBool,
      ),
      defaultTenantLocation: pulumi.decodeOptionalInput(
        map['defaultTenantLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
