// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The URIs that are the public endpoints of the account.
class const AccountPropertiesEndpointsResponse({
  /// Gets the catalog endpoint.
  required final pulumi.Input<String> catalog,

  /// Gets the scan endpoint.
  required final pulumi.Input<String> scan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'catalog': catalog, 'scan': scan};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeInput(map['catalog'], pulumi.decodeString),
      scan: pulumi.decodeInput(map['scan'], pulumi.decodeString),
    );
  }
}
