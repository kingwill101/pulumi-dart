// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_authorizer_authorizer_args_doc}
/// The set of arguments for Authorizer.
/// {@endtemplate}
/// {@macro pulumi_iot_authorizer_authorizer_args_doc}
class const AuthorizerArgs({
  /// The ARN of the authorizer's Lambda function.
  required final pulumi.Input<String> authorizerFunctionArn,

  /// Specifies whether the HTTP caching is enabled or not. Default: `false`.
  final pulumi.Input<bool?>? enableCachingForHttp,

  /// The name of the authorizer.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies whether AWS IoT validates the token signature in an authorization request. Default: `false`.
  final pulumi.Input<bool?>? signingDisabled,

  /// The status of Authorizer request at creation. Valid values: `ACTIVE`, `INACTIVE`. Default: `ACTIVE`.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to this resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the token key used to extract the token from the HTTP headers. This value is required if signing is enabled in your authorizer.
  final pulumi.Input<String?>? tokenKeyName,

  /// The public keys used to verify the digital signature returned by your custom authentication service. This value is required if signing is enabled in your authorizer.
  final pulumi.Input<Map<String, String>?>? tokenSigningPublicKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerFunctionArn': authorizerFunctionArn,
      'enableCachingForHttp': ?enableCachingForHttp,
      'name': ?name,
      'region': ?region,
      'signingDisabled': ?signingDisabled,
      'status': ?status,
      'tags': ?tags,
      'tokenKeyName': ?tokenKeyName,
      'tokenSigningPublicKeys': ?tokenSigningPublicKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerFunctionArn: pulumi.decodeInput(
        map['authorizerFunctionArn'],
        pulumi.decodeString,
      ),
      enableCachingForHttp: pulumi.decodeOptionalInput(
        map['enableCachingForHttp'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      signingDisabled: pulumi.decodeOptionalInput(
        map['signingDisabled'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tokenKeyName: pulumi.decodeOptionalInput(
        map['tokenKeyName'],
        pulumi.decodeString,
      ),
      tokenSigningPublicKeys: pulumi.decodeOptionalInput(
        map['tokenSigningPublicKeys'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
