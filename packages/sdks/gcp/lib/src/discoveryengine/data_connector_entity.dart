// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataConnectorEntity({
  /// (Output)
  /// The full resource name of the associated data store for the source
  /// entity.
  /// Format: `projects/*/locations/*/collections/*/dataStores/*`.
  /// When the connector is initialized by the DataConnectorService.SetUpDataConnector
  /// method, a DataStore is automatically created for each source entity.
  final pulumi.Input<String?>? dataStore,

  /// The name of the entity. Supported values by data source:
  /// * Salesforce: `Lead`, `Opportunity`, `Contact`, `Account`, `Case`, `Contract`, `Campaign`
  /// * Jira: project, issue, attachment, comment, worklog
  /// * Confluence: `Content`, `Space`
  final pulumi.Input<String?>? entityName,

  /// Attributes for indexing.
  /// Key: Field name.
  /// Value: The key property to map a field to, such as `title`, and
  /// `description`. Supported key properties:
  final pulumi.Input<Map<String, String>?>? keyPropertyMappings,

  /// The parameters for the entity to facilitate data ingestion.
  final pulumi.Input<String?>? params,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStore': ?dataStore,
      'entityName': ?entityName,
      'keyPropertyMappings': ?keyPropertyMappings,
      'params': ?params,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStore: pulumi.decodeOptionalInput(
        map['dataStore'],
        pulumi.decodeString,
      ),
      entityName: pulumi.decodeOptionalInput(
        map['entityName'],
        pulumi.decodeString,
      ),
      keyPropertyMappings: pulumi.decodeOptionalInput(
        map['keyPropertyMappings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      params: pulumi.decodeOptionalInput(map['params'], pulumi.decodeString),
    );
  }
}
