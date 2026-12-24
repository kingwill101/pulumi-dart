// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineScaleSetGalleryApplication({
  /// Specifies the URI to an Azure Blob that will replace the default configuration for the package if provided. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? configurationBlobUri,

  /// Specifies the order in which the packages have to be installed. Possible values are between `0` and `2147483647`. Defaults to `0`. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? order,

  /// Specifies a passthrough value for more generic context. This field can be any valid `string` value. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tag,

  /// Specifies the Gallery Application Version resource ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationBlobUri': ?configurationBlobUri,
      'order': ?order,
      'tag': ?tag,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationBlobUri: pulumi.decodeOptionalInput(
        map['configurationBlobUri'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
