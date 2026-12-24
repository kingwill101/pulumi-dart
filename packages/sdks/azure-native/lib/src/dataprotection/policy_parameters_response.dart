import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_operational_store_parameters_response.dart';
import 'blob_backup_datasource_parameters_response.dart';
import 'kubernetes_cluster_backup_datasource_parameters_response.dart';

/// Parameters in Policy
class const PolicyParametersResponse({
  /// Gets or sets the Backup Data Source Parameters
  final pulumi.Input<List<dynamic>?>? backupDatasourceParametersList,

  /// Gets or sets the DataStore Parameters
  final pulumi.Input<List<AzureOperationalStoreParametersResponse>?>?
  dataStoreParametersList,
}) {
  /// Typed view of [backupDatasourceParametersList].
  pulumi.Output<
    List<PolicyParametersResponseBackupDatasourceParametersListUnion>?
  >?
  get backupDatasourceParametersListValue =>
      backupDatasourceParametersList?.toOutput().apply<
        List<PolicyParametersResponseBackupDatasourceParametersListUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<PolicyParametersResponseBackupDatasourceParametersListUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    PolicyParametersResponseBackupDatasourceParametersListUnion
                  >(
                    items,
                    PolicyParametersResponseBackupDatasourceParametersListUnion
                        .fromValue,
                  ),
            ),
      );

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

/// Typed variants selected by the 'objectType' wire property.
sealed class PolicyParametersResponseBackupDatasourceParametersListUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PolicyParametersResponseBackupDatasourceParametersListUnion item => item,
    BlobBackupDatasourceParametersResponse item =>
      PolicyParametersResponseBackupDatasourceParametersListUnionAsBlobBackupDatasourceParametersResponse(
        item,
      ),
    KubernetesClusterBackupDatasourceParametersResponse item =>
      PolicyParametersResponseBackupDatasourceParametersListUnionAsKubernetesClusterBackupDatasourceParametersResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PolicyParametersResponseBackupDatasourceParametersListUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PolicyParametersResponseBackupDatasourceParametersListUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['objectType']) {
    'BlobBackupDatasourceParameters' =>
      PolicyParametersResponseBackupDatasourceParametersListUnionAsBlobBackupDatasourceParametersResponse(
        BlobBackupDatasourceParametersResponse.fromMap(map),
      ),
    'KubernetesClusterBackupDatasourceParameters' =>
      PolicyParametersResponseBackupDatasourceParametersListUnionAsKubernetesClusterBackupDatasourceParametersResponse(
        KubernetesClusterBackupDatasourceParametersResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PolicyParametersResponseBackupDatasourceParametersListUnion discriminator',
    ),
  };
}

final class const PolicyParametersResponseBackupDatasourceParametersListUnionAsBlobBackupDatasourceParametersResponse(
  final BlobBackupDatasourceParametersResponse value,
) extends PolicyParametersResponseBackupDatasourceParametersListUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'BlobBackupDatasourceParameters',
    ...value.toMap(),
  };
}

final class const PolicyParametersResponseBackupDatasourceParametersListUnionAsKubernetesClusterBackupDatasourceParametersResponse(
  final KubernetesClusterBackupDatasourceParametersResponse value,
) extends PolicyParametersResponseBackupDatasourceParametersListUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'KubernetesClusterBackupDatasourceParameters',
    ...value.toMap(),
  };
}
