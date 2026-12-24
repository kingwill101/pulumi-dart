// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recommendationengine_v1beta1_get_catalog_item_args_doc}
/// Arguments for getCatalogItem.
/// {@endtemplate}
/// {@macro pulumi_recommendationengine_v1beta1_get_catalog_item_args_doc}
class const GetCatalogItemArgs({
  required final pulumi.Input<String> catalogId,
  required final pulumi.Input<String> catalogItemId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'catalogItemId': catalogItemId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      catalogItemId: pulumi.decodeInput(
        map['catalogItemId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
