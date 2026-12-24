// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cosmos_db_settings_response.dart';

class const ServiceManagedResourcesSettingsResponse({
  final pulumi.Input<CosmosDbSettingsResponse?>? cosmosDb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosDb':
          ?pulumi.Input.mapOptionalInputValue<
            CosmosDbSettingsResponse,
            Map<String, dynamic>
          >(cosmosDb, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosDb: pulumi.decodeOptionalObjectInput(
        map['cosmosDb'],
        CosmosDbSettingsResponse.fromMap,
      ),
    );
  }
}
