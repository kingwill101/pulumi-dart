// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExampleResourceF1Resource({
  /// ## - Points to an f1 table to use.
  ///
  /// - Expected Format:
  /// - {group}.{table_name}
  final pulumi.Input<String?>? f1Table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'f1Table': ?f1Table};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      f1Table: pulumi.decodeOptionalInput(map['f1Table'], pulumi.decodeString),
    );
  }
}
