// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_connection_auth_parameters_api_key.dart';
import 'event_connection_auth_parameters_basic.dart';
import 'event_connection_auth_parameters_connectivity_parameters.dart';
import 'event_connection_auth_parameters_invocation_http_parameters.dart';
import 'event_connection_auth_parameters_oauth.dart';

class const EventConnectionAuthParameters({
  /// Parameters used for API_KEY authorization. An API key to include in the header for each authentication request. A maximum of 1 are allowed. Conflicts with `basic` and `oauth`. Documented below.
  final pulumi.Input<EventConnectionAuthParametersApiKey?>? apiKey,

  /// Parameters used for BASIC authorization. A maximum of 1 are allowed. Conflicts with `apiKey` and `oauth`. Documented below.
  final pulumi.Input<EventConnectionAuthParametersBasic?>? basic,

  /// Parameters used for `oauth` with private API. Documented below.
  final pulumi.Input<EventConnectionAuthParametersConnectivityParameters?>?
  connectivityParameters,

  /// Invocation HTTP Parameters are additional credentials used to sign each Invocation of the ApiDestination created from this Connection. If the ApiDestination Rule Target has additional HttpParameters, the values will be merged together, with the Connection Invocation HTTP Parameters taking precedence. Secret values are stored and managed by AWS Secrets Manager. A maximum of 1 are allowed. Documented below.
  final pulumi.Input<EventConnectionAuthParametersInvocationHttpParameters?>?
  invocationHttpParameters,

  /// Parameters used for OAUTH_CLIENT_CREDENTIALS authorization. A maximum of 1 are allowed. Conflicts with `basic` and `apiKey`. Documented below.
  final pulumi.Input<EventConnectionAuthParametersOauth?>? oauth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey':
          ?pulumi.Input.mapOptionalInputValue<
            EventConnectionAuthParametersApiKey,
            Map<String, dynamic>
          >(apiKey, (value) => value.toMap()),
      'basic':
          ?pulumi.Input.mapOptionalInputValue<
            EventConnectionAuthParametersBasic,
            Map<String, dynamic>
          >(basic, (value) => value.toMap()),
      'connectivityParameters':
          ?pulumi.Input.mapOptionalInputValue<
            EventConnectionAuthParametersConnectivityParameters,
            Map<String, dynamic>
          >(connectivityParameters, (value) => value.toMap()),
      'invocationHttpParameters':
          ?pulumi.Input.mapOptionalInputValue<
            EventConnectionAuthParametersInvocationHttpParameters,
            Map<String, dynamic>
          >(invocationHttpParameters, (value) => value.toMap()),
      'oauth':
          ?pulumi.Input.mapOptionalInputValue<
            EventConnectionAuthParametersOauth,
            Map<String, dynamic>
          >(oauth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalObjectInput(
        map['apiKey'],
        EventConnectionAuthParametersApiKey.fromMap,
      ),
      basic: pulumi.decodeOptionalObjectInput(
        map['basic'],
        EventConnectionAuthParametersBasic.fromMap,
      ),
      connectivityParameters: pulumi.decodeOptionalObjectInput(
        map['connectivityParameters'],
        EventConnectionAuthParametersConnectivityParameters.fromMap,
      ),
      invocationHttpParameters: pulumi.decodeOptionalObjectInput(
        map['invocationHttpParameters'],
        EventConnectionAuthParametersInvocationHttpParameters.fromMap,
      ),
      oauth: pulumi.decodeOptionalObjectInput(
        map['oauth'],
        EventConnectionAuthParametersOauth.fromMap,
      ),
    );
  }
}
