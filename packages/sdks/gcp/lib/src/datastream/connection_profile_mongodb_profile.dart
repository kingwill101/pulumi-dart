// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_mongodb_profile_host_address.dart';
import 'connection_profile_mongodb_profile_ssl_config.dart';
import 'connection_profile_mongodb_profile_standard_connection_format.dart';

class const ConnectionProfileMongodbProfile({
  /// A map of additional options for the MongoDB connection.
  /// Keys are case-sensitive and should match the official
  /// MongoDB connection string options: https://www.mongodb.com/docs/manual/reference/connection-string-options/
  final pulumi.Input<Map<String, String>?>? additionalOptions,

  /// List of host addresses for a MongoDB cluster.
  /// Structure is documented below.
  required final pulumi.Input<List<ConnectionProfileMongodbProfileHostAddress>>
  hostAddresses,

  /// Password for the MongoDB connection. Mutually exclusive with
  /// secretManagerStoredPassword.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// Name of the replica set.
  final pulumi.Input<String?>? replicaSet,

  /// A reference to a Secret Manager resource name storing the MongoDB
  /// connection password. Mutually exclusive with password.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? secretManagerStoredPassword,

  /// Srv connection format. Mutually exclusive with
  /// standard_connection_Format.
  final pulumi.Input<Map<String, dynamic>?>? srvConnectionFormat,

  /// SSL configuration for the MongoDB connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileMongodbProfileSslConfig?>? sslConfig,

  /// Standard connection format. Mutually exclusive with
  /// srv_connection_format.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileMongodbProfileStandardConnectionFormat?>?
  standardConnectionFormat,

  /// Username for the MongoDB connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalOptions': ?additionalOptions,
      'hostAddresses':
          pulumi.Input.mapInputValue<
            List<ConnectionProfileMongodbProfileHostAddress>,
            List<Map<String, dynamic>>
          >(
            hostAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionProfileMongodbProfileHostAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'password': ?password,
      'replicaSet': ?replicaSet,
      'secretManagerStoredPassword': ?secretManagerStoredPassword,
      'srvConnectionFormat': ?srvConnectionFormat,
      'sslConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileMongodbProfileSslConfig,
            Map<String, dynamic>
          >(sslConfig, (value) => value.toMap()),
      'standardConnectionFormat':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileMongodbProfileStandardConnectionFormat,
            Map<String, dynamic>
          >(standardConnectionFormat, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalOptions: pulumi.decodeOptionalInput(
        map['additionalOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hostAddresses: pulumi.decodeInput(
        map['hostAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionProfileMongodbProfileHostAddress.fromMap,
        ),
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      replicaSet: pulumi.decodeOptionalInput(
        map['replicaSet'],
        pulumi.decodeString,
      ),
      secretManagerStoredPassword: pulumi.decodeOptionalInput(
        map['secretManagerStoredPassword'],
        pulumi.decodeString,
      ),
      srvConnectionFormat: pulumi.decodeOptionalInput(
        map['srvConnectionFormat'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      sslConfig: pulumi.decodeOptionalObjectInput(
        map['sslConfig'],
        ConnectionProfileMongodbProfileSslConfig.fromMap,
      ),
      standardConnectionFormat: pulumi.decodeOptionalObjectInput(
        map['standardConnectionFormat'],
        ConnectionProfileMongodbProfileStandardConnectionFormat.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
