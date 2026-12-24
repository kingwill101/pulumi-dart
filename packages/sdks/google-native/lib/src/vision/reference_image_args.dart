// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bounding_poly.dart';

/// {@template pulumi_vision_v1_reference_image_args_doc}
/// The set of arguments for ReferenceImage.
/// {@endtemplate}
/// {@macro pulumi_vision_v1_reference_image_args_doc}
class const ReferenceImageArgs({
  /// Optional. Bounding polygons around the areas of interest in the reference image. If this field is empty, the system will try to detect regions of interest. At most 10 bounding polygons will be used. The provided shape is converted into a non-rotated rectangle. Once converted, the small edge of the rectangle must be greater than or equal to 300 pixels. The aspect ratio must be 1:4 or less (i.e. 1:3 is ok; 1:5 is not).
  final pulumi.Input<List<BoundingPoly>?>? boundingPolys,
  final pulumi.Input<String?>? location,

  /// The resource name of the reference image. Format is: `projects/PROJECT_ID/locations/LOC_ID/products/PRODUCT_ID/referenceImages/IMAGE_ID`. This field is ignored when creating a reference image.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,

  /// A user-supplied resource id for the ReferenceImage to be added. If set, the server will attempt to use this value as the resource id. If it is already in use, an error is returned with code ALREADY_EXISTS. Must be at most 128 characters long. It cannot contain the character `/`.
  final pulumi.Input<String?>? referenceImageId,

  /// The Google Cloud Storage URI of the reference image. The URI must start with `gs://`.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingPolys':
          ?pulumi.Input.mapOptionalInputValue<
            List<BoundingPoly>,
            List<Map<String, dynamic>>
          >(
            boundingPolys,
            (value) =>
                pulumi.Input.encodeList<BoundingPoly, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'name': ?name,
      'productId': productId,
      'project': ?project,
      'referenceImageId': ?referenceImageId,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingPolys: pulumi.decodeOptionalInput(
        map['boundingPolys'],
        (value) => pulumi.decodeObjectList(value, BoundingPoly.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      referenceImageId: pulumi.decodeOptionalInput(
        map['referenceImageId'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
