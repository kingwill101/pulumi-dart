// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_v1_get_data_taxonomy_args_doc}
/// Arguments for getDataTaxonomy.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_get_data_taxonomy_args_doc}
class const GetDataTaxonomyArgs({
  required final pulumi.Input<String> dataTaxonomyId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTaxonomyId': dataTaxonomyId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTaxonomyId: pulumi.decodeInput(
        map['dataTaxonomyId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
