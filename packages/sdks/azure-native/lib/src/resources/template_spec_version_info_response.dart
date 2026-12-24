// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// High-level information about a Template Spec version.
class const TemplateSpecVersionInfoResponse({
  /// Template Spec version description.
  required final pulumi.Input<String> description,

  /// The timestamp of when the version was created.
  required final pulumi.Input<String> timeCreated,

  /// The timestamp of when the version was last modified.
  required final pulumi.Input<String> timeModified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'timeCreated': timeCreated,
      'timeModified': timeModified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      timeCreated: pulumi.decodeInput(map['timeCreated'], pulumi.decodeString),
      timeModified: pulumi.decodeInput(
        map['timeModified'],
        pulumi.decodeString,
      ),
    );
  }
}
