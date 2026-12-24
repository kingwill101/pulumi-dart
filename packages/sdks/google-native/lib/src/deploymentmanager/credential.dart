// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_auth.dart';
import 'service_account.dart';

/// The credential used by Deployment Manager and TypeProvider. Only one of the options is permitted.
class const Credential({
  /// Basic Auth Credential, only used by TypeProvider.
  final pulumi.Input<BasicAuth?>? basicAuth,

  /// Service Account Credential, only used by Deployment.
  final pulumi.Input<ServiceAccount?>? serviceAccount,

  /// Specify to use the project default credential, only supported by Deployment.
  final pulumi.Input<bool?>? useProjectDefault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuth':
          ?pulumi.Input.mapOptionalInputValue<BasicAuth, Map<String, dynamic>>(
            basicAuth,
            (value) => value.toMap(),
          ),
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAccount,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'useProjectDefault': ?useProjectDefault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuth: pulumi.decodeOptionalObjectInput(
        map['basicAuth'],
        BasicAuth.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        ServiceAccount.fromMap,
      ),
      useProjectDefault: pulumi.decodeOptionalInput(
        map['useProjectDefault'],
        pulumi.decodeBool,
      ),
    );
  }
}
