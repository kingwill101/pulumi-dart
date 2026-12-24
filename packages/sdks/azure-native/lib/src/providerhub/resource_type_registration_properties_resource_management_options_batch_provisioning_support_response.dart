import 'package:pulumi/pulumi.dart' as pulumi;

/// Batch provisioning support.
class const ResourceTypeRegistrationPropertiesResourceManagementOptionsBatchProvisioningSupportResponse({
  /// Supported operations.
  final pulumi.Input<String?>? supportedOperations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'supportedOperations': ?supportedOperations};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportedOperations: pulumi.decodeOptionalInput(
        map['supportedOperations'],
        pulumi.decodeString,
      ),
    );
  }
}
