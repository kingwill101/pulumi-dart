// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vision_v1_get_product_set_args_doc}
/// Arguments for getProductSet.
/// {@endtemplate}
/// {@macro pulumi_vision_v1_get_product_set_args_doc}
class const GetProductSetArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> productSetId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'productSetId': productSetId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      productSetId: pulumi.decodeInput(
        map['productSetId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
