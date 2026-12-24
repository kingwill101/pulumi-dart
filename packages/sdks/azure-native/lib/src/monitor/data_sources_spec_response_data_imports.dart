// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_import_sources_response_event_hub.dart';

/// Specifications of pull based data sources
class const DataSourcesSpecResponseDataImports({
  /// Definition of Event Hub configuration.
  final pulumi.Input<DataImportSourcesResponseEventHub?>? eventHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHub':
          ?pulumi.Input.mapOptionalInputValue<
            DataImportSourcesResponseEventHub,
            Map<String, dynamic>
          >(eventHub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHub: pulumi.decodeOptionalObjectInput(
        map['eventHub'],
        DataImportSourcesResponseEventHub.fromMap,
      ),
    );
  }
}
