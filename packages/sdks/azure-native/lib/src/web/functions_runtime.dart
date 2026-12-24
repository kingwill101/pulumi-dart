// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Function app runtime name and version.
class const FunctionsRuntime({
  /// Function app runtime name. Available options: dotnet-isolated, node, java, powershell, python, custom
  final pulumi.Input<dynamic>? name,

  /// Function app runtime version. Example: 8 (for dotnet-isolated)
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
