// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification for an App Service Environment to use for this resource.
class const HostingEnvironmentProfileResponse({
  /// Resource ID of the App Service Environment.
  final pulumi.Input<String?>? id,

  /// Name of the App Service Environment.
  required final pulumi.Input<String> name,

  /// Resource type of the App Service Environment.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': name, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
