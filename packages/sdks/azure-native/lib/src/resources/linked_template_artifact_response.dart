// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Template Spec artifact containing an embedded Azure Resource Manager template for use as a linked template.
class const LinkedTemplateArtifactResponse({
  /// A filesystem safe relative path of the artifact.
  required final pulumi.Input<String> path,

  /// The Azure Resource Manager template.
  required final pulumi.Input<dynamic> template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'template': template};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      template: pulumi.decodeInput(map['template'], (value) => value),
    );
  }
}
