// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Protected item model properties.
class const ProtectedItemModelProperties({
  /// Protected item model custom properties.
  required final pulumi.Input<dynamic> customProperties,

  /// Gets or sets the policy name.
  required final pulumi.Input<String> policyName,

  /// Gets or sets the replication extension name.
  required final pulumi.Input<String> replicationExtensionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': customProperties,
      'policyName': policyName,
      'replicationExtensionName': replicationExtensionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      replicationExtensionName: pulumi.decodeInput(
        map['replicationExtensionName'],
        pulumi.decodeString,
      ),
    );
  }
}
