// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single automation scope.
class const AutomationScopeResponse({
  /// The resources scope description.
  final pulumi.Input<String?>? description,

  /// The resources scope path. Can be the subscription on which the automation is defined on or a resource group under that subscription (fully qualified Azure resource IDs).
  final pulumi.Input<String?>? scopePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'scopePath': ?scopePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      scopePath: pulumi.decodeOptionalInput(
        map['scopePath'],
        pulumi.decodeString,
      ),
    );
  }
}
