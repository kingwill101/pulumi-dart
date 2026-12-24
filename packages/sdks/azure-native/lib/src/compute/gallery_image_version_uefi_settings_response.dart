// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uefi_key_signatures_response.dart';

/// Contains UEFI settings for the image version.
class const GalleryImageVersionUefiSettingsResponse({
  /// Additional UEFI key signatures that will be added to the image in addition to the signature templates
  final pulumi.Input<UefiKeySignaturesResponse?>? additionalSignatures,

  /// The name of the template(s) that contains default UEFI key signatures that will be added to the image.
  final pulumi.Input<List<String>?>? signatureTemplateNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalSignatures':
          ?pulumi.Input.mapOptionalInputValue<
            UefiKeySignaturesResponse,
            Map<String, dynamic>
          >(additionalSignatures, (value) => value.toMap()),
      'signatureTemplateNames': ?signatureTemplateNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalSignatures: pulumi.decodeOptionalObjectInput(
        map['additionalSignatures'],
        UefiKeySignaturesResponse.fromMap,
      ),
      signatureTemplateNames: pulumi.decodeOptionalInput(
        map['signatureTemplateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
