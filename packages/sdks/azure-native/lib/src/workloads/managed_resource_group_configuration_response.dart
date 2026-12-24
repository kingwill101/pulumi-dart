import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed resource group configuration
class const ManagedResourceGroupConfigurationResponse({
  /// Managed resource group name
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
