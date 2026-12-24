import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SingleHeaderModelProperties
class const SingleHeaderModelPropertiesResponse({
  /// The name of the query header to inspect.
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
