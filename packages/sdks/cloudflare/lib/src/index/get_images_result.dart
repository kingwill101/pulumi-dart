// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_result_image.dart';

class const GetImagesResult({
  required final pulumi.Input<List<GetImagesResultImage>> images,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'images':
          pulumi.Input.mapInputValue<
            List<GetImagesResultImage>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  GetImagesResultImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeObjectList(value, GetImagesResultImage.fromMap),
      ),
    );
  }
}
