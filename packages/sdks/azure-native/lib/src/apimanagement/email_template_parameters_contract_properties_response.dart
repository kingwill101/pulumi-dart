// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Email Template Parameter contract.
class const EmailTemplateParametersContractPropertiesResponse({
  /// Template parameter description.
  final pulumi.Input<String?>? description,

  /// Template parameter name.
  final pulumi.Input<String?>? name,

  /// Template parameter title.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
