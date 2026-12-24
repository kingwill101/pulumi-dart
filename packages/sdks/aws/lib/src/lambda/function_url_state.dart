// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_url_cors.dart';

/// Input properties used for looking up and filtering FunctionUrl resources.
class const FunctionUrlState({
  /// Type of authentication that the function URL uses. Valid values are `AWS_IAM` and `NONE`.
  final pulumi.Input<String?>? authorizationType,

  /// Cross-origin resource sharing (CORS) settings for the function URL. See below.
  final pulumi.Input<FunctionUrlCors?>? cors,

  /// ARN of the Lambda function.
  final pulumi.Input<String?>? functionArn,

  /// Name or ARN of the Lambda function.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? functionName,

  /// HTTP URL endpoint for the function in the format `https://&lt;url_id&gt;.lambda-url.&lt;region&gt;.on.aws/`.
  final pulumi.Input<String?>? functionUrl,

  /// How the Lambda function responds to an invocation. Valid values are `BUFFERED` (default) and `RESPONSE_STREAM`.
  final pulumi.Input<String?>? invokeMode,

  /// Alias name or `$LATEST`.
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Generated ID for the endpoint.
  final pulumi.Input<String?>? urlId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationType': ?authorizationType,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionUrlCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'functionArn': ?functionArn,
      'functionName': ?functionName,
      'functionUrl': ?functionUrl,
      'invokeMode': ?invokeMode,
      'qualifier': ?qualifier,
      'region': ?region,
      'urlId': ?urlId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationType: pulumi.decodeOptionalInput(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        FunctionUrlCors.fromMap,
      ),
      functionArn: pulumi.decodeOptionalInput(
        map['functionArn'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      functionUrl: pulumi.decodeOptionalInput(
        map['functionUrl'],
        pulumi.decodeString,
      ),
      invokeMode: pulumi.decodeOptionalInput(
        map['invokeMode'],
        pulumi.decodeString,
      ),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      urlId: pulumi.decodeOptionalInput(map['urlId'], pulumi.decodeString),
    );
  }
}
