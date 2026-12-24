// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_url_cor.dart';

/// Result data returned by getFunctionUrl.
class const GetFunctionUrlResult({
  /// Type of authentication that the function URL uses.
  final String? authorizationType,

  /// Cross-origin resource sharing (CORS) settings for the function URL. See below.
  final List<GetFunctionUrlCor>? cors,

  /// When the function URL was created, in [ISO-8601 format](https://www.w3.org/TR/NOTE-datetime).
  final String? creationTime,

  /// ARN of the function.
  final String? functionArn,
  final String? functionName,

  /// HTTP URL endpoint for the function in the format `https://&lt;url_id&gt;.lambda-url.&lt;region&gt;.on.aws/`.
  final String? functionUrl,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Whether the Lambda function responds in `BUFFERED` or `RESPONSE_STREAM` mode.
  final String? invokeMode,

  /// When the function URL configuration was last updated, in [ISO-8601 format](https://www.w3.org/TR/NOTE-datetime).
  final String? lastModifiedTime,
  final String? qualifier,
  final String? region,

  /// Generated ID for the endpoint.
  final String? urlId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationType': ?authorizationType,
      'cors': ?switch (cors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFunctionUrlCor, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'creationTime': ?creationTime,
      'functionArn': ?functionArn,
      'functionName': ?functionName,
      'functionUrl': ?functionUrl,
      'id': ?id,
      'invokeMode': ?invokeMode,
      'lastModifiedTime': ?lastModifiedTime,
      'qualifier': ?qualifier,
      'region': ?region,
      'urlId': ?urlId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationType: pulumi.decodeOptional(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeOptional(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, GetFunctionUrlCor.fromMap),
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      functionArn: pulumi.decodeOptional(
        map['functionArn'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptional(
        map['functionName'],
        pulumi.decodeString,
      ),
      functionUrl: pulumi.decodeOptional(
        map['functionUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      invokeMode: pulumi.decodeOptional(map['invokeMode'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      qualifier: pulumi.decodeOptional(map['qualifier'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      urlId: pulumi.decodeOptional(map['urlId'], pulumi.decodeString),
    );
  }
}
