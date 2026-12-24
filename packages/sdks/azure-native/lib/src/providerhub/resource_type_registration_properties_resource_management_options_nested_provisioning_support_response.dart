// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Nested provisioning support.
class const ResourceTypeRegistrationPropertiesResourceManagementOptionsNestedProvisioningSupportResponse({
  /// Minimum API version.
  final pulumi.Input<String?>? minimumApiVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minimumApiVersion': ?minimumApiVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumApiVersion: pulumi.decodeOptionalInput(
        map['minimumApiVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
