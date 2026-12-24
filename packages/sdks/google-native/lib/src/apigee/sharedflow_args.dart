// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_sharedflow_args_doc}
/// The set of arguments for Sharedflow.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_sharedflow_args_doc}
class const SharedflowArgs({
  /// Required. Must be set to either `import` or `validate`.
  required final pulumi.Input<String> action,

  /// The HTTP Content-Type header value specifying the content type of the body.
  final pulumi.Input<String?>? contentType,

  /// The HTTP request/response body as raw binary.
  final pulumi.Input<String?>? data,

  /// Application specific response metadata. Must be set in the first response for streaming APIs.
  final pulumi.Input<List<Map<String, String>>?>? extensions,

  /// Required. The name to give the shared flow
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'contentType': ?contentType,
      'data': ?data,
      'extensions': ?extensions,
      'name': ?name,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
