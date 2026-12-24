// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_method_custom.dart';
import 'broker_authenticator_method_sat.dart';
import 'broker_authenticator_method_x509.dart';

/// Set of broker authentication policies. Only one method is supported for each entry.
class const BrokerAuthenticatorMethods({
  /// Custom authentication configuration.
  final pulumi.Input<BrokerAuthenticatorMethodCustom?>? customSettings,

  /// Custom authentication configuration.
  required final pulumi.Input<dynamic> method,

  /// ServiceAccountToken authentication configuration.
  final pulumi.Input<BrokerAuthenticatorMethodSat?>?
  serviceAccountTokenSettings,

  /// X.509 authentication configuration.
  final pulumi.Input<BrokerAuthenticatorMethodX509?>? x509Settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodCustom,
            Map<String, dynamic>
          >(customSettings, (value) => value.toMap()),
      'method': method,
      'serviceAccountTokenSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodSat,
            Map<String, dynamic>
          >(serviceAccountTokenSettings, (value) => value.toMap()),
      'x509Settings':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodX509,
            Map<String, dynamic>
          >(x509Settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSettings: pulumi.decodeOptionalObjectInput(
        map['customSettings'],
        BrokerAuthenticatorMethodCustom.fromMap,
      ),
      method: pulumi.decodeInput(map['method'], (value) => value),
      serviceAccountTokenSettings: pulumi.decodeOptionalObjectInput(
        map['serviceAccountTokenSettings'],
        BrokerAuthenticatorMethodSat.fromMap,
      ),
      x509Settings: pulumi.decodeOptionalObjectInput(
        map['x509Settings'],
        BrokerAuthenticatorMethodX509.fromMap,
      ),
    );
  }
}
