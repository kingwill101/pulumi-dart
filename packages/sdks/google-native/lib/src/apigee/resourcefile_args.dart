// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_resourcefile_args_doc}
/// The set of arguments for Resourcefile.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_resourcefile_args_doc}
class const ResourcefileArgs({
  /// The HTTP Content-Type header value specifying the content type of the body.
  final pulumi.Input<String?>? contentType,

  /// The HTTP request/response body as raw binary.
  final pulumi.Input<String?>? data,
  required final pulumi.Input<String> environmentId,

  /// Application specific response metadata. Must be set in the first response for streaming APIs.
  final pulumi.Input<List<Map<String, String>>?>? extensions,

  /// File to upload.
  final pulumi.Input<dynamic>? file,

  /// Required. Name of the resource file. Must match the regular expression: [a-zA-Z0-9:/\\!@#$%^&{}\[\]()+\-=,.~'` ]{1,255}
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> organizationId,

  /// Required. Resource file type. {{ resource_file_type }}
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'data': ?data,
      'environmentId': environmentId,
      'extensions': ?extensions,
      'file': ?file,
      'name': name,
      'organizationId': organizationId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      file: pulumi.decodeOptionalInput(map['file'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
