// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PluginConfigTemplateAdditionalConfigTemplateMultiSelectOption({
  /// Description of the option.
  final pulumi.Input<String?>? description,

  /// Display name of the option.
  required final pulumi.Input<String> displayName,

  /// Id of the option.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
