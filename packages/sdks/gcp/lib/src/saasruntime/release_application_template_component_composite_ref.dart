// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReleaseApplicationTemplateComponentCompositeRef({
  /// (Output)
  /// Reference to the ApplicationTemplate resource.
  final pulumi.Input<String?>? applicationTemplate,

  /// (Output)
  /// Revision of the ApplicationTemplate.
  final pulumi.Input<String?>? revision,

  /// (Output)
  /// Reference to the ongoing import and replication operation. Opaque for external usage.
  final pulumi.Input<String?>? syncOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationTemplate': ?applicationTemplate,
      'revision': ?revision,
      'syncOperation': ?syncOperation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationTemplate: pulumi.decodeOptionalInput(
        map['applicationTemplate'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      syncOperation: pulumi.decodeOptionalInput(
        map['syncOperation'],
        pulumi.decodeString,
      ),
    );
  }
}
