// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_v1_get_attribute_args_doc}
/// Arguments for getAttribute.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_get_attribute_args_doc}
class const GetAttributeArgs({
  required final pulumi.Input<String> attributeId,
  required final pulumi.Input<String> dataTaxonomyId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeId': attributeId,
      'dataTaxonomyId': dataTaxonomyId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeId: pulumi.decodeInput(map['attributeId'], pulumi.decodeString),
      dataTaxonomyId: pulumi.decodeInput(
        map['dataTaxonomyId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
