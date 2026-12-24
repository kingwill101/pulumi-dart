// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vision_v1_get_reference_image_args_doc}
/// Arguments for getReferenceImage.
/// {@endtemplate}
/// {@macro pulumi_vision_v1_get_reference_image_args_doc}
class const GetReferenceImageArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> referenceImageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'productId': productId,
      'project': ?project,
      'referenceImageId': referenceImageId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      referenceImageId: pulumi.decodeInput(
        map['referenceImageId'],
        pulumi.decodeString,
      ),
    );
  }
}
