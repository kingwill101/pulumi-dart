// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GalleryApplicationVersionSource({
  /// The Storage Blob URI of the default configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? defaultConfigurationLink,

  /// The Storage Blob URI of the source application package. Changing this forces a new resource to be created.
  required final pulumi.Input<String> mediaLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultConfigurationLink': ?defaultConfigurationLink,
      'mediaLink': mediaLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultConfigurationLink: pulumi.decodeOptionalInput(
        map['defaultConfigurationLink'],
        pulumi.decodeString,
      ),
      mediaLink: pulumi.decodeInput(map['mediaLink'], pulumi.decodeString),
    );
  }
}
