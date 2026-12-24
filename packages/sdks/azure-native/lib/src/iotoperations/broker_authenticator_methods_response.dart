// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_method_custom_response.dart';
import 'broker_authenticator_method_sat_response.dart';
import 'broker_authenticator_method_x509_response.dart';

/// Set of broker authentication policies. Only one method is supported for each entry.
class const BrokerAuthenticatorMethodsResponse({
  /// Custom authentication configuration.
  final pulumi.Input<BrokerAuthenticatorMethodCustomResponse?>? customSettings,

  /// Custom authentication configuration.
  required final pulumi.Input<String> method,

  /// ServiceAccountToken authentication configuration.
  final pulumi.Input<BrokerAuthenticatorMethodSatResponse?>?
  serviceAccountTokenSettings,

  /// X.509 authentication configuration.
  final pulumi.Input<BrokerAuthenticatorMethodX509Response?>? x509Settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodCustomResponse,
            Map<String, dynamic>
          >(customSettings, (value) => value.toMap()),
      'method': method,
      'serviceAccountTokenSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodSatResponse,
            Map<String, dynamic>
          >(serviceAccountTokenSettings, (value) => value.toMap()),
      'x509Settings':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodX509Response,
            Map<String, dynamic>
          >(x509Settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSettings: pulumi.decodeOptionalObjectInput(
        map['customSettings'],
        BrokerAuthenticatorMethodCustomResponse.fromMap,
      ),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      serviceAccountTokenSettings: pulumi.decodeOptionalObjectInput(
        map['serviceAccountTokenSettings'],
        BrokerAuthenticatorMethodSatResponse.fromMap,
      ),
      x509Settings: pulumi.decodeOptionalObjectInput(
        map['x509Settings'],
        BrokerAuthenticatorMethodX509Response.fromMap,
      ),
    );
  }
}
