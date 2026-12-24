// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_tag_description_args_doc}
/// The set of arguments for ApiTagDescription.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_tag_description_args_doc}
class const ApiTagDescriptionArgs({
  /// API revision identifier. Must be unique in the current API Management service instance. Non-current revision has ;rev=n as a suffix where n is the revision number.
  required final pulumi.Input<String> apiId,

  /// Description of the Tag.
  final pulumi.Input<String?>? description,

  /// Description of the external resources describing the tag.
  final pulumi.Input<String?>? externalDocsDescription,

  /// Absolute URL of external resources describing the tag.
  final pulumi.Input<String?>? externalDocsUrl,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Tag description identifier. Used when creating tagDescription for API/Tag association. Based on API and Tag names.
  final pulumi.Input<String?>? tagDescriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'description': ?description,
      'externalDocsDescription': ?externalDocsDescription,
      'externalDocsUrl': ?externalDocsUrl,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'tagDescriptionId': ?tagDescriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      externalDocsDescription: pulumi.decodeOptionalInput(
        map['externalDocsDescription'],
        pulumi.decodeString,
      ),
      externalDocsUrl: pulumi.decodeOptionalInput(
        map['externalDocsUrl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      tagDescriptionId: pulumi.decodeOptionalInput(
        map['tagDescriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
