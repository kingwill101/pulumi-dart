// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_data_sources_data_import_event_hub_data_source.dart';

class const DataCollectionRuleDataSourcesDataImport({
  /// An `eventHubDataSource` block as defined below.
  required final pulumi.Input<
    List<DataCollectionRuleDataSourcesDataImportEventHubDataSource>
  >
  eventHubDataSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubDataSources':
          pulumi.Input.mapInputValue<
            List<DataCollectionRuleDataSourcesDataImportEventHubDataSource>,
            List<Map<String, dynamic>>
          >(
            eventHubDataSources,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesDataImportEventHubDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubDataSources: pulumi.decodeInput(
        map['eventHubDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesDataImportEventHubDataSource.fromMap,
        ),
      ),
    );
  }
}
