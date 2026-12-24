// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cosmos_db_settings.dart';

class const ServiceManagedResourcesSettings({
  final pulumi.Input<CosmosDbSettings?>? cosmosDb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosDb':
          ?pulumi.Input.mapOptionalInputValue<
            CosmosDbSettings,
            Map<String, dynamic>
          >(cosmosDb, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosDb: pulumi.decodeOptionalObjectInput(
        map['cosmosDb'],
        CosmosDbSettings.fromMap,
      ),
    );
  }
}
