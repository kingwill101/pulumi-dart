// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_update_configuration_target_azure_query.dart';
import 'software_update_configuration_target_non_azure_query.dart';

class const SoftwareUpdateConfigurationTarget({
  /// One or more `azureQuery` blocks as defined above.
  final pulumi.Input<List<SoftwareUpdateConfigurationTargetAzureQuery>?>?
  azureQueries,

  /// One or more `nonAzureQuery` blocks as defined above.
  final pulumi.Input<List<SoftwareUpdateConfigurationTargetNonAzureQuery>?>?
  nonAzureQueries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<SoftwareUpdateConfigurationTargetAzureQuery>,
            List<Map<String, dynamic>>
          >(
            azureQueries,
            (value) =>
                pulumi.Input.encodeList<
                  SoftwareUpdateConfigurationTargetAzureQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nonAzureQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<SoftwareUpdateConfigurationTargetNonAzureQuery>,
            List<Map<String, dynamic>>
          >(
            nonAzureQueries,
            (value) =>
                pulumi.Input.encodeList<
                  SoftwareUpdateConfigurationTargetNonAzureQuery,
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
          SoftwareUpdateConfigurationTargetAzureQuery.fromMap,
        ),
      ),
      nonAzureQueries: pulumi.decodeOptionalInput(
        map['nonAzureQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          SoftwareUpdateConfigurationTargetNonAzureQuery.fromMap,
        ),
      ),
    );
  }
}
