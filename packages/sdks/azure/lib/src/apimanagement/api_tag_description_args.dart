// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_tag_description_api_tag_description_args_doc}
/// The set of arguments for ApiTagDescription.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_tag_description_api_tag_description_args_doc}
class const ApiTagDescriptionArgs({
  /// The The ID of the API Management API Tag. Changing this forces a new API Management API Tag Description to be created.
  required final pulumi.Input<String> apiTagId,

  /// The description of the Tag.
  final pulumi.Input<String?>? description,

  /// The description of the external documentation resources describing the tag.
  final pulumi.Input<String?>? externalDocumentationDescription,

  /// The URL of external documentation resources describing the tag.
  final pulumi.Input<String?>? externalDocumentationUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiTagId': apiTagId,
      'description': ?description,
      'externalDocumentationDescription': ?externalDocumentationDescription,
      'externalDocumentationUrl': ?externalDocumentationUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiTagId: pulumi.decodeInput(map['apiTagId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      externalDocumentationDescription: pulumi.decodeOptionalInput(
        map['externalDocumentationDescription'],
        pulumi.decodeString,
      ),
      externalDocumentationUrl: pulumi.decodeOptionalInput(
        map['externalDocumentationUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
