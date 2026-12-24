// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uefi_key_signatures.dart';

/// Contains UEFI settings for the image version.
class const GalleryImageVersionUefiSettings({
  /// Additional UEFI key signatures that will be added to the image in addition to the signature templates
  final pulumi.Input<UefiKeySignatures?>? additionalSignatures,

  /// The name of the template(s) that contains default UEFI key signatures that will be added to the image.
  final pulumi.Input<List<dynamic>?>? signatureTemplateNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalSignatures':
          ?pulumi.Input.mapOptionalInputValue<
            UefiKeySignatures,
            Map<String, dynamic>
          >(additionalSignatures, (value) => value.toMap()),
      'signatureTemplateNames': ?signatureTemplateNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalSignatures: pulumi.decodeOptionalObjectInput(
        map['additionalSignatures'],
        UefiKeySignatures.fromMap,
      ),
      signatureTemplateNames: pulumi.decodeOptionalInput(
        map['signatureTemplateNames'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
