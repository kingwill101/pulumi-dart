// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_tag_api_tag_args_doc}
/// The set of arguments for ApiTag.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_tag_api_tag_args_doc}
class const ApiTagArgs({
  /// The ID of the API Management API. Changing this forces a new API Management API Tag to be created.
  required final pulumi.Input<String> apiId,

  /// The name of the tag. It must be known in the API Management instance. Changing this forces a new API Management API Tag to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiId': apiId, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
