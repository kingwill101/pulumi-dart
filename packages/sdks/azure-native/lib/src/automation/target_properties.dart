// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_query_properties.dart';
import 'non_azure_query_properties.dart';

/// Group specific to the update configuration.
class const TargetProperties({
  /// List of Azure queries in the software update configuration.
  final pulumi.Input<List<AzureQueryProperties>?>? azureQueries,

  /// List of non Azure queries in the software update configuration.
  final pulumi.Input<List<NonAzureQueryProperties>?>? nonAzureQueries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureQueryProperties>,
            List<Map<String, dynamic>>
          >(
            azureQueries,
            (value) =>
                pulumi.Input.encodeList<
                  AzureQueryProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nonAzureQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<NonAzureQueryProperties>,
            List<Map<String, dynamic>>
          >(
            nonAzureQueries,
            (value) =>
                pulumi.Input.encodeList<
                  NonAzureQueryProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureQueries: pulumi.decodeOptionalInput(
        map['azureQueries'],
        (value) => pulumi.decodeObjectList(value, AzureQueryProperties.fromMap),
      ),
      nonAzureQueries: pulumi.decodeOptionalInput(
        map['nonAzureQueries'],
        (value) =>
            pulumi.decodeObjectList(value, NonAzureQueryProperties.fromMap),
      ),
    );
  }
}
