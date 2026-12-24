// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an image source that is an image version in an Azure Compute Gallery or a Direct Shared Gallery.
class const ImageTemplateSharedImageVersionSource({
  /// ARM resource id of the image version. When image version name is 'latest', the version is evaluated when the image build takes place.
  required final pulumi.Input<String> imageVersionId,

  /// Specifies the type of source image you want to start with.
  /// Expected value is 'SharedImageVersion'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageVersionId': imageVersionId, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageVersionId: pulumi.decodeInput(
        map['imageVersionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
