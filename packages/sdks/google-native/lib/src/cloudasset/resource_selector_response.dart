// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the resource to analyze for access policies, which may be set directly on the resource, or on ancestors such as organizations, folders or projects.
class const ResourceSelectorResponse({
  /// The [full resource name] (https://cloud.google.com/asset-inventory/docs/resource-name-format) of a resource of [supported resource types](https://cloud.google.com/asset-inventory/docs/supported-asset-types#analyzable_asset_types).
  required final pulumi.Input<String> fullResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fullResourceName': fullResourceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullResourceName: pulumi.decodeInput(
        map['fullResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
