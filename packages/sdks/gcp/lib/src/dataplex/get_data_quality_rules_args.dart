// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_get_data_quality_rules_get_data_quality_rules_args_doc}
/// Arguments for getDataQualityRules.
/// {@endtemplate}
/// {@macro pulumi_dataplex_get_data_quality_rules_get_data_quality_rules_args_doc}
class const GetDataQualityRulesArgs({
  /// The ID of the data profile scan which the generation of quality rules will be basing on.
  required final pulumi.Input<String> dataScanId,

  /// The location where the referenced data profile scan resides.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the datascan belongs.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataScanId': dataScanId,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataScanId: pulumi.decodeInput(map['dataScanId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
