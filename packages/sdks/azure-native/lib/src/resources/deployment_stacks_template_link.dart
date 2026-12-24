// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Entity representing the reference to the template.
class const DeploymentStacksTemplateLink({
  /// If included, must match the ContentVersion in the template.
  final pulumi.Input<String?>? contentVersion,

  /// The resourceId of a Template Spec. Use either the id or uri property, but not both.
  final pulumi.Input<String?>? id,

  /// The query string (for example, a SAS token) to be used with the templateLink URI.
  final pulumi.Input<String?>? queryString,

  /// The relativePath property can be used to deploy a linked template at a location relative to the parent. If the parent template was linked with a TemplateSpec, this will reference an artifact in the TemplateSpec.  If the parent was linked with a URI, the child deployment will be a combination of the parent and relativePath URIs.
  final pulumi.Input<String?>? relativePath,

  /// The URI of the template to deploy. Use either the uri or id property, but not both.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentVersion': ?contentVersion,
      'id': ?id,
      'queryString': ?queryString,
      'relativePath': ?relativePath,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentVersion: pulumi.decodeOptionalInput(
        map['contentVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      queryString: pulumi.decodeOptionalInput(
        map['queryString'],
        pulumi.decodeString,
      ),
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
