// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_method_custom_response.dart';
import 'broker_authenticator_method_sat_response.dart';
import 'broker_authenticator_method_svid_response.dart';
import 'broker_authenticator_method_username_password_response.dart';
import 'broker_authenticator_method_x509_response.dart';

/// Collection of different CrdAuthenticator methods of Broker Resource. NOTE Enum - Only one method is supported for each entry.
class const BrokerAuthenticatorMethodsResponse({
  /// Custom Authentication Method.
  final pulumi.Input<BrokerAuthenticatorMethodCustomResponse?>? custom,

  /// Service Account Token Method.
  final pulumi.Input<BrokerAuthenticatorMethodSatResponse?>? sat,

  /// Service Account Token Method.
  final pulumi.Input<BrokerAuthenticatorMethodSvidResponse?>? svid,

  /// UsernamePassword Method.
  final pulumi.Input<BrokerAuthenticatorMethodUsernamePasswordResponse?>?
  usernamePassword,

  /// X509 Method.
  final pulumi.Input<BrokerAuthenticatorMethodX509Response?>? x509,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'custom':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodCustomResponse,
            Map<String, dynamic>
          >(custom, (value) => value.toMap()),
      'sat':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodSatResponse,
            Map<String, dynamic>
          >(sat, (value) => value.toMap()),
      'svid':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodSvidResponse,
            Map<String, dynamic>
          >(svid, (value) => value.toMap()),
      'usernamePassword':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodUsernamePasswordResponse,
            Map<String, dynamic>
          >(usernamePassword, (value) => value.toMap()),
      'x509':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodX509Response,
            Map<String, dynamic>
          >(x509, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      custom: pulumi.decodeOptionalObjectInput(
        map['custom'],
        BrokerAuthenticatorMethodCustomResponse.fromMap,
      ),
      sat: pulumi.decodeOptionalObjectInput(
        map['sat'],
        BrokerAuthenticatorMethodSatResponse.fromMap,
      ),
      svid: pulumi.decodeOptionalObjectInput(
        map['svid'],
        BrokerAuthenticatorMethodSvidResponse.fromMap,
      ),
      usernamePassword: pulumi.decodeOptionalObjectInput(
        map['usernamePassword'],
        BrokerAuthenticatorMethodUsernamePasswordResponse.fromMap,
      ),
      x509: pulumi.decodeOptionalObjectInput(
        map['x509'],
        BrokerAuthenticatorMethodX509Response.fromMap,
      ),
    );
  }
}
