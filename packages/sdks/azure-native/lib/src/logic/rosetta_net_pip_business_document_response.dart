// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The RosettaNet ProcessConfiguration business document settings.
class const RosettaNetPipBusinessDocumentResponse({
  /// The business document description.
  final pulumi.Input<String?>? description,

  /// The business document name.
  required final pulumi.Input<String> name,

  /// The business document version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
