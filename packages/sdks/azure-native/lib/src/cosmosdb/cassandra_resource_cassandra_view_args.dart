// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_view_resource.dart';
import 'create_update_options.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_cosmosdb_cassandra_resource_cassandra_view_args_doc}
/// The set of arguments for CassandraResourceCassandraView.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_cassandra_resource_cassandra_view_args_doc}
class const CassandraResourceCassandraViewArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Identity for the resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Cosmos DB keyspace name.
  required final pulumi.Input<String> keyspaceName,

  /// The location of the resource group to which the resource belongs.
  final pulumi.Input<String?>? location,

  /// A key-value pair of options to be applied for the request. This corresponds to the headers sent with the request.
  final pulumi.Input<CreateUpdateOptions?>? options,

  /// The standard JSON format of a Cassandra view
  required final pulumi.Input<CassandraViewResource> resource,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final pulumi.Input<Map<String, String>?>? tags,

  /// Cosmos DB view name.
  final pulumi.Input<String?>? viewName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyspaceName': keyspaceName,
      'location': ?location,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            CreateUpdateOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'resource':
          pulumi.Input.mapInputValue<
            CassandraViewResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'viewName': ?viewName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      keyspaceName: pulumi.decodeInput(
        map['keyspaceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        CreateUpdateOptions.fromMap,
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        CassandraViewResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      viewName: pulumi.decodeOptionalInput(
        map['viewName'],
        pulumi.decodeString,
      ),
    );
  }
}
