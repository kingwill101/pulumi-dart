// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ftp_server_external_config.dart';
import 'ftp_server_internal_config.dart';

/// {@template pulumi_storage_ftp_server_ftp_server_args_doc}
/// The set of arguments for FtpServer.
/// {@endtemplate}
/// {@macro pulumi_storage_ftp_server_ftp_server_args_doc}
class const FtpServerArgs({
  /// The access type for this SFTP server. Possible values: INTERNAL, EXTERNAL
  /// Possible values are: `INTERNAL`, `EXTERNAL`.
  required final pulumi.Input<String> accessType,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A display name for the server.
  final pulumi.Input<String?>? displayName,

  /// Configuration for external access type SFTP servers.
  /// Structure is documented below.
  final pulumi.Input<FtpServerExternalConfig?>? externalConfig,

  /// Configuration for internal access type SFTP servers.
  /// Structure is documented below.
  final pulumi.Input<FtpServerInternalConfig?>? internalConfig,

  /// A set of key/value label pairs to assign to the Storage FTP Server.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location (region) of the Storage FTP Server.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A unique ID for the server. Must start with a lowercase letter, and end with a lowercase letter or number. Can contain lowercase letters, numbers, and hyphens. Maximum 30 characters.
  required final pulumi.Input<String> serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': accessType,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'externalConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FtpServerExternalConfig,
            Map<String, dynamic>
          >(externalConfig, (value) => value.toMap()),
      'internalConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FtpServerInternalConfig,
            Map<String, dynamic>
          >(internalConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'serverId': serverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeInput(map['accessType'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      externalConfig: pulumi.decodeOptionalObjectInput(
        map['externalConfig'],
        FtpServerExternalConfig.fromMap,
      ),
      internalConfig: pulumi.decodeOptionalObjectInput(
        map['internalConfig'],
        FtpServerInternalConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
    );
  }
}
