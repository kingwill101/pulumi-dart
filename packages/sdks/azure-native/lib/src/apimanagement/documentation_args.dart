// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_documentation_args_doc}
/// The set of arguments for Documentation.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_documentation_args_doc}
class const DocumentationArgs({
  /// Markdown documentation content.
  final pulumi.Input<String?>? content,

  /// Documentation identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? documentationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// documentation title.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'documentationId': ?documentationId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      documentationId: pulumi.decodeOptionalInput(
        map['documentationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
