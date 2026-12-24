// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Config Template Properties
class const ConfigTemplateProperties({
  /// Description of config template
  required final pulumi.Input<String> description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
    );
  }
}
