// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_operational_store_parameters_response.dart';

/// Parameters in Policy
class const PolicyParametersResponse({
  /// Gets or sets the Backup Data Source Parameters
  final pulumi.Input<List<dynamic>?>? backupDatasourceParametersList,

  /// Gets or sets the DataStore Parameters
  final pulumi.Input<List<AzureOperationalStoreParametersResponse>?>?
  dataStoreParametersList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupDatasourceParametersList': ?backupDatasourceParametersList,
      'dataStoreParametersList':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureOperationalStoreParametersResponse>,
            List<Map<String, dynamic>>
          >(
            dataStoreParametersList,
            (value) =>
                pulumi.Input.encodeList<
                  AzureOperationalStoreParametersResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupDatasourceParametersList: pulumi.decodeOptionalInput(
        map['backupDatasourceParametersList'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      dataStoreParametersList: pulumi.decodeOptionalInput(
        map['dataStoreParametersList'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureOperationalStoreParametersResponse.fromMap,
        ),
      ),
    );
  }
}
