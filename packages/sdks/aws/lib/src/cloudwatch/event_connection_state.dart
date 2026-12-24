// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_connection_auth_parameters.dart';
import 'event_connection_invocation_connectivity_parameters.dart';

/// Input properties used for looking up and filtering EventConnection resources.
class const EventConnectionState({
  /// ARN of the connection.
  final pulumi.Input<String?>? arn,

  /// Parameters used for authorization. A maximum of 1 are allowed. Documented below.
  final pulumi.Input<EventConnectionAuthParameters?>? authParameters,

  /// Type of authorization to use for the connection. One of `API_KEY`,`BASIC`,`OAUTH_CLIENT_CREDENTIALS`.
  final pulumi.Input<String?>? authorizationType,

  /// Description for the connection. Maximum of 512 characters.
  final pulumi.Input<String?>? description,

  /// Parameters to use for invoking a private API. Documented below.
  final pulumi.Input<EventConnectionInvocationConnectivityParameters?>?
  invocationConnectivityParameters,

  /// Identifier of the AWS KMS customer managed key for EventBridge to use, if you choose to use a customer managed key to encrypt this connection. The identifier can be the key ARN, KeyId, key alias, or key alias ARN.
  final pulumi.Input<String?>? kmsKeyIdentifier,

  /// The name for the connection. Maximum of 64 characters consisting of numbers, lower/upper case letters, .,-,_.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the secret created from the authorization parameters specified for the connection.
  final pulumi.Input<String?>? secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authParameters':
          ?pulumi.Input.mapOptionalInputValue<
            EventConnectionAuthParameters,
            Map<String, dynamic>
          >(authParameters, (value) => value.toMap()),
      'authorizationType': ?authorizationType,
      'description': ?description,
      'invocationConnectivityParameters':
          ?pulumi.Input.mapOptionalInputValue<
            EventConnectionInvocationConnectivityParameters,
            Map<String, dynamic>
          >(invocationConnectivityParameters, (value) => value.toMap()),
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'name': ?name,
      'region': ?region,
      'secretArn': ?secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authParameters: pulumi.decodeOptionalObjectInput(
        map['authParameters'],
        EventConnectionAuthParameters.fromMap,
      ),
      authorizationType: pulumi.decodeOptionalInput(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      invocationConnectivityParameters: pulumi.decodeOptionalObjectInput(
        map['invocationConnectivityParameters'],
        EventConnectionInvocationConnectivityParameters.fromMap,
      ),
      kmsKeyIdentifier: pulumi.decodeOptionalInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
