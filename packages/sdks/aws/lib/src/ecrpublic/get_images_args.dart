// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_image_id.dart';

/// {@template pulumi_ecrpublic_get_images_get_images_args_doc}
/// Arguments for getImages.
/// {@endtemplate}
/// {@macro pulumi_ecrpublic_get_images_get_images_args_doc}
class const GetImagesArgs({
  /// One or more image ID filters. Each image ID can use either a tag or digest (or both). Each object has the following attributes:
  final pulumi.Input<List<GetImagesImageId>?>? imageIds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS account ID associated with the public registry that contains the repository. If not specified, the default public registry is assumed.
  final pulumi.Input<String?>? registryId,

  /// Name of the public repository.
  required final pulumi.Input<String> repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetImagesImageId>,
            List<Map<String, dynamic>>
          >(
            imageIds,
            (value) =>
                pulumi.Input.encodeList<GetImagesImageId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'region': ?region,
      'registryId': ?registryId,
      'repositoryName': repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageIds: pulumi.decodeOptionalInput(
        map['imageIds'],
        (value) => pulumi.decodeObjectList(value, GetImagesImageId.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
