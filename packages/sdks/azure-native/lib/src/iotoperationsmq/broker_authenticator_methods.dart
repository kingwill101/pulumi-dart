// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_method_custom.dart';
import 'broker_authenticator_method_sat.dart';
import 'broker_authenticator_method_svid.dart';
import 'broker_authenticator_method_username_password.dart';
import 'broker_authenticator_method_x509.dart';

/// Collection of different CrdAuthenticator methods of Broker Resource. NOTE Enum - Only one method is supported for each entry.
class const BrokerAuthenticatorMethods({
  /// Custom Authentication Method.
  final pulumi.Input<BrokerAuthenticatorMethodCustom?>? custom,

  /// Service Account Token Method.
  final pulumi.Input<BrokerAuthenticatorMethodSat?>? sat,

  /// Service Account Token Method.
  final pulumi.Input<BrokerAuthenticatorMethodSvid?>? svid,

  /// UsernamePassword Method.
  final pulumi.Input<BrokerAuthenticatorMethodUsernamePassword?>?
  usernamePassword,

  /// X509 Method.
  final pulumi.Input<BrokerAuthenticatorMethodX509?>? x509,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'custom':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodCustom,
            Map<String, dynamic>
          >(custom, (value) => value.toMap()),
      'sat':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodSat,
            Map<String, dynamic>
          >(sat, (value) => value.toMap()),
      'svid':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodSvid,
            Map<String, dynamic>
          >(svid, (value) => value.toMap()),
      'usernamePassword':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodUsernamePassword,
            Map<String, dynamic>
          >(usernamePassword, (value) => value.toMap()),
      'x509':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodX509,
            Map<String, dynamic>
          >(x509, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      custom: pulumi.decodeOptionalObjectInput(
        map['custom'],
        BrokerAuthenticatorMethodCustom.fromMap,
      ),
      sat: pulumi.decodeOptionalObjectInput(
        map['sat'],
        BrokerAuthenticatorMethodSat.fromMap,
      ),
      svid: pulumi.decodeOptionalObjectInput(
        map['svid'],
        BrokerAuthenticatorMethodSvid.fromMap,
      ),
      usernamePassword: pulumi.decodeOptionalObjectInput(
        map['usernamePassword'],
        BrokerAuthenticatorMethodUsernamePassword.fromMap,
      ),
      x509: pulumi.decodeOptionalObjectInput(
        map['x509'],
        BrokerAuthenticatorMethodX509.fromMap,
      ),
    );
  }
}
