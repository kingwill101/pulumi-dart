import 'package:pulumi/pulumi.dart' as pulumi;

/// Network function definition group properties.
class const NetworkFunctionDefinitionGroupPropertiesFormat({
  /// The network function definition group description.
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
