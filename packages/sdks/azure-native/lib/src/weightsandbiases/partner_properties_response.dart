// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Partner's specific Properties
class const PartnerPropertiesResponse({
  /// The region of the instance
  required final pulumi.Input<String> region,

  /// The subdomain of the instance
  required final pulumi.Input<String> subdomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': region, 'subdomain': subdomain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      subdomain: pulumi.decodeInput(map['subdomain'], pulumi.decodeString),
    );
  }
}
