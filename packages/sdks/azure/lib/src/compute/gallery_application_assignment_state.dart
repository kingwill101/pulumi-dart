// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GalleryApplicationAssignment resources.
class const GalleryApplicationAssignmentState({
  /// Specifies the URI to an Azure Blob that will replace the default configuration for the package if provided. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? configurationBlobUri,

  /// The ID of the Gallery Application Version. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? galleryApplicationVersionId,

  /// Specifies the order in which the packages have to be installed. Possible values are between `0` and `2147483647`. Defaults to `0`.
  final pulumi.Input<int?>? order,

  /// Specifies a passthrough value for more generic context. This field can be any valid `string` value. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tag,

  /// The ID of the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationBlobUri': ?configurationBlobUri,
      'galleryApplicationVersionId': ?galleryApplicationVersionId,
      'order': ?order,
      'tag': ?tag,
      'virtualMachineId': ?virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationBlobUri: pulumi.decodeOptionalInput(
        map['configurationBlobUri'],
        pulumi.decodeString,
      ),
      galleryApplicationVersionId: pulumi.decodeOptionalInput(
        map['galleryApplicationVersionId'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      virtualMachineId: pulumi.decodeOptionalInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
