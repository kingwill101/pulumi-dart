// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearning_datastore_datalake_gen2_datastore_datalake_gen2_args_doc}
/// The set of arguments for DatastoreDatalakeGen2.
/// {@endtemplate}
/// {@macro pulumi_machinelearning_datastore_datalake_gen2_datastore_datalake_gen2_args_doc}
class const DatastoreDatalakeGen2Args({
  /// An URL used for authentication.
  final pulumi.Input<String?>? authorityUrl,

  /// The object ID of the Service Principal.
  final pulumi.Input<String?>? clientId,

  /// The secret of the Service Principal.
  final pulumi.Input<String?>? clientSecret,

  /// Text used to describe the asset. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<String?>? description,

  /// The name of the Machine Learning DataStore. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<String?>? name,

  /// Specifies which identity to use when retrieving data from the specified source. Defaults to `None`. Possible values are `None`, `WorkspaceSystemAssignedIdentity` and `WorkspaceUserAssignedIdentity`.
  final pulumi.Input<String?>? serviceDataIdentity,

  /// The ID of the Storage Account Container. Changing this forces a new Machine Learning DataStore to be created.
  required final pulumi.Input<String> storageContainerId,

  /// A mapping of tags which should be assigned to the Machine Learning DataStore. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Tenant which the Service Principal belongs to.
  final pulumi.Input<String?>? tenantId,

  /// The ID of the Machine Learning Workspace. Changing this forces a new Machine Learning DataStore to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorityUrl': ?authorityUrl,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'description': ?description,
      'name': ?name,
      'serviceDataIdentity': ?serviceDataIdentity,
      'storageContainerId': storageContainerId,
      'tags': ?tags,
      'tenantId': ?tenantId,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorityUrl: pulumi.decodeOptionalInput(
        map['authorityUrl'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceDataIdentity: pulumi.decodeOptionalInput(
        map['serviceDataIdentity'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
