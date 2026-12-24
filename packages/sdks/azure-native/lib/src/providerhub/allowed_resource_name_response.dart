// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AllowedResourceNameResponse({
  /// Get action verb.
  final pulumi.Input<String?>? getActionVerb,

  /// Resource name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'getActionVerb': ?getActionVerb, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      getActionVerb: pulumi.decodeOptionalInput(
        map['getActionVerb'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
