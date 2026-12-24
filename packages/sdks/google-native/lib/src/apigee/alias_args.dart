// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_alias_args_doc}
/// The set of arguments for Alias.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_alias_args_doc}
class const AliasArgs({
  /// Alias for the key/certificate pair. Values must match the regular expression `[\w\s-.]{1,255}`. This must be provided for all formats except `selfsignedcert`; self-signed certs may specify the alias in either this parameter or the JSON body.
  final pulumi.Input<String?>? alias,

  /// The HTTP Content-Type header value specifying the content type of the body.
  final pulumi.Input<String?>? contentType,

  /// The HTTP request/response body as raw binary.
  final pulumi.Input<String?>? data,
  required final pulumi.Input<String> environmentId,

  /// Application specific response metadata. Must be set in the first response for streaming APIs.
  final pulumi.Input<List<Map<String, String>>?>? extensions,

  /// File to upload.
  final pulumi.Input<dynamic>? file,

  /// Required. Format of the data. Valid values include: `selfsignedcert`, `keycertfile`, or `pkcs12`
  required final pulumi.Input<String> format,

  /// Flag that specifies whether to ignore expiry validation. If set to `true`, no expiry validation will be performed.
  final pulumi.Input<bool?>? ignoreExpiryValidation,

  /// Flag that specifies whether to ignore newline validation. If set to `true`, no error is thrown when the file contains a certificate chain with no newline between each certificate. Defaults to `false`.
  final pulumi.Input<bool?>? ignoreNewlineValidation,
  required final pulumi.Input<String> keystoreId,
  required final pulumi.Input<String> organizationId,

  /// DEPRECATED: For improved security, specify the password in the request body instead of using the query parameter. To specify the password in the request body, set `Content-type: multipart/form-data` part with name `password`. Password for the private key file, if required.
  final pulumi.Input<String?>? password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'contentType': ?contentType,
      'data': ?data,
      'environmentId': environmentId,
      'extensions': ?extensions,
      'file': ?file,
      'format': format,
      'ignoreExpiryValidation': ?ignoreExpiryValidation,
      'ignoreNewlineValidation': ?ignoreNewlineValidation,
      'keystoreId': keystoreId,
      'organizationId': organizationId,
      'password': ?password,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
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
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      ignoreExpiryValidation: pulumi.decodeOptionalInput(
        map['ignoreExpiryValidation'],
        pulumi.decodeBool,
      ),
      ignoreNewlineValidation: pulumi.decodeOptionalInput(
        map['ignoreNewlineValidation'],
        pulumi.decodeBool,
      ),
      keystoreId: pulumi.decodeInput(map['keystoreId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
    );
  }
}
