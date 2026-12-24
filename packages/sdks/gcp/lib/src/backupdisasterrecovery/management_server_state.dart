// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_server_management_uri.dart';
import 'management_server_network.dart';

/// Input properties used for looking up and filtering ManagementServer resources.
class const ManagementServerState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The location for the management server (management console)
  final pulumi.Input<String?>? location,

  /// The management console URI
  /// Structure is documented below.
  final pulumi.Input<List<ManagementServerManagementUri>?>? managementUris,

  /// The name of management server (management console)
  final pulumi.Input<String?>? name,

  /// Network details to create management server (management console).
  /// Structure is documented below.
  final pulumi.Input<List<ManagementServerNetwork>?>? networks,

  /// The oauth2ClientId of management console.
  final pulumi.Input<String?>? oauth2ClientId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The type of management server (management console).
  /// Default value is `BACKUP_RESTORE`.
  /// Possible values are: `BACKUP_RESTORE`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'location': ?location,
      'managementUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementServerManagementUri>,
            List<Map<String, dynamic>>
          >(
            managementUris,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementServerManagementUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementServerNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementServerNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauth2ClientId': ?oauth2ClientId,
      'project': ?project,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementUris: pulumi.decodeOptionalInput(
        map['managementUris'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementServerManagementUri.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, ManagementServerNetwork.fromMap),
      ),
      oauth2ClientId: pulumi.decodeOptionalInput(
        map['oauth2ClientId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
