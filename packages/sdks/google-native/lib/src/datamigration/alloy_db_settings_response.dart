// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_response.dart';
import 'primary_instance_settings_response.dart';
import 'user_password_response.dart';

/// Settings for creating an AlloyDB cluster.
class const AlloyDbSettingsResponse({
  /// Optional. The database engine major version. This is an optional field. If a database version is not supplied at cluster creation time, then a default database version will be used.
  required final pulumi.Input<String> databaseVersion,

  /// Optional. The encryption config can be specified to encrypt the data disks and other persistent data resources of a cluster with a customer-managed encryption key (CMEK). When this field is not specified, the cluster will then use default encryption scheme to protect the user data.
  required final pulumi.Input<EncryptionConfigResponse> encryptionConfig,

  /// Input only. Initial user to setup during cluster creation. Required.
  required final pulumi.Input<UserPasswordResponse> initialUser,

  /// Labels for the AlloyDB cluster created by DMS. An object containing a list of 'key', 'value' pairs.
  required final pulumi.Input<Map<String, String>> labels,
  required final pulumi.Input<PrimaryInstanceSettingsResponse>
  primaryInstanceSettings,

  /// The resource link for the VPC network in which cluster resources are created and from which they are accessible via Private IP. The network must belong to the same project as the cluster. It is specified in the form: "projects/{project_number}/global/networks/{network_id}". This is required to create a cluster.
  required final pulumi.Input<String> vpcNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseVersion': databaseVersion,
      'encryptionConfig':
          pulumi.Input.mapInputValue<
            EncryptionConfigResponse,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'initialUser':
          pulumi.Input.mapInputValue<
            UserPasswordResponse,
            Map<String, dynamic>
          >(initialUser, (value) => value.toMap()),
      'labels': labels,
      'primaryInstanceSettings':
          pulumi.Input.mapInputValue<
            PrimaryInstanceSettingsResponse,
            Map<String, dynamic>
          >(primaryInstanceSettings, (value) => value.toMap()),
      'vpcNetwork': vpcNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseVersion: pulumi.decodeInput(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeObjectInput(
        map['encryptionConfig'],
        EncryptionConfigResponse.fromMap,
      ),
      initialUser: pulumi.decodeObjectInput(
        map['initialUser'],
        UserPasswordResponse.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      primaryInstanceSettings: pulumi.decodeObjectInput(
        map['primaryInstanceSettings'],
        PrimaryInstanceSettingsResponse.fromMap,
      ),
      vpcNetwork: pulumi.decodeInput(map['vpcNetwork'], pulumi.decodeString),
    );
  }
}
