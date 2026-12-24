// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an image source that is an image version in an Azure Compute Gallery or a Direct Shared Gallery.
class const ImageTemplateSharedImageVersionSourceResponse({
  /// Exact ARM resource id of the image version. This readonly field differs from the image version Id in 'imageVersionId' only if the version name specified in 'imageVersionId' field is 'latest'.
  required final pulumi.Input<String> exactVersion,

  /// ARM resource id of the image version. When image version name is 'latest', the version is evaluated when the image build takes place.
  required final pulumi.Input<String> imageVersionId,

  /// Specifies the type of source image you want to start with.
  /// Expected value is 'SharedImageVersion'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactVersion': exactVersion,
      'imageVersionId': imageVersionId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactVersion: pulumi.decodeInput(
        map['exactVersion'],
        pulumi.decodeString,
      ),
      imageVersionId: pulumi.decodeInput(
        map['imageVersionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
