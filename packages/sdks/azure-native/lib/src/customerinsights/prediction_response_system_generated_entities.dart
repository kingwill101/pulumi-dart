// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// System generated entities.
class const PredictionResponseSystemGeneratedEntities({
  /// Generated interaction types.
  final pulumi.Input<List<String>?>? generatedInteractionTypes,

  /// Generated KPIs.
  final pulumi.Input<Map<String, String>?>? generatedKpis,

  /// Generated links.
  final pulumi.Input<List<String>?>? generatedLinks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generatedInteractionTypes': ?generatedInteractionTypes,
      'generatedKpis': ?generatedKpis,
      'generatedLinks': ?generatedLinks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generatedInteractionTypes: pulumi.decodeOptionalInput(
        map['generatedInteractionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      generatedKpis: pulumi.decodeOptionalInput(
        map['generatedKpis'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      generatedLinks: pulumi.decodeOptionalInput(
        map['generatedLinks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
