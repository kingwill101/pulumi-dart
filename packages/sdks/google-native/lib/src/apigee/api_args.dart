// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_api_args_doc}
/// The set of arguments for Api.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_api_args_doc}
class const ApiArgs({
  /// Action to perform when importing an API proxy configuration bundle. Set this parameter to one of the following values: * `import` to import the API proxy configuration bundle. * `validate` to validate the API proxy configuration bundle without importing it.
  final pulumi.Input<String?>? action,

  /// The HTTP Content-Type header value specifying the content type of the body.
  final pulumi.Input<String?>? contentType,

  /// The HTTP request/response body as raw binary.
  final pulumi.Input<String?>? data,

  /// Application specific response metadata. Must be set in the first response for streaming APIs.
  final pulumi.Input<List<Map<String, String>>?>? extensions,

  /// File to upload.
  final pulumi.Input<dynamic>? file,

  /// Name of the API proxy. Restrict the characters used to: A-Za-z0-9._-
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Ignored. All uploads are validated regardless of the value of this field. Maintained for compatibility with Apigee Edge API.
  final pulumi.Input<bool?>? validate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'contentType': ?contentType,
      'data': ?data,
      'extensions': ?extensions,
      'file': ?file,
      'name': ?name,
      'organizationId': organizationId,
      'validate': ?validate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      file: pulumi.decodeOptionalInput(map['file'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      validate: pulumi.decodeOptionalInput(map['validate'], pulumi.decodeBool),
    );
  }
}
