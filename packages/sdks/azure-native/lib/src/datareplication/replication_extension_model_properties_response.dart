// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Replication extension model properties.
class const ReplicationExtensionModelPropertiesResponse({
  /// Replication extension model custom properties.
  required final pulumi.Input<dynamic> customProperties,

  /// Gets or sets the provisioning state of the replication extension.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': customProperties,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
