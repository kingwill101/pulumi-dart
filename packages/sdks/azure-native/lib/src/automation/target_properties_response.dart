// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_query_properties_response.dart';
import 'non_azure_query_properties_response.dart';

/// Group specific to the update configuration.
class const TargetPropertiesResponse({
  /// List of Azure queries in the software update configuration.
  final pulumi.Input<List<AzureQueryPropertiesResponse>?>? azureQueries,

  /// List of non Azure queries in the software update configuration.
  final pulumi.Input<List<NonAzureQueryPropertiesResponse>?>? nonAzureQueries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureQueryPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            azureQueries,
            (value) =>
                pulumi.Input.encodeList<
                  AzureQueryPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nonAzureQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<NonAzureQueryPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            nonAzureQueries,
            (value) =>
                pulumi.Input.encodeList<
                  NonAzureQueryPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureQueries: pulumi.decodeOptionalInput(
        map['azureQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureQueryPropertiesResponse.fromMap,
        ),
      ),
      nonAzureQueries: pulumi.decodeOptionalInput(
        map['nonAzureQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          NonAzureQueryPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
