import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_operational_store_parameters.dart';
import 'blob_backup_datasource_parameters.dart';
import 'kubernetes_cluster_backup_datasource_parameters.dart';

/// Parameters in Policy
class const PolicyParameters({
  /// Gets or sets the Backup Data Source Parameters
  final pulumi.Input<List<dynamic>?>? backupDatasourceParametersList,

  /// Gets or sets the DataStore Parameters
  final pulumi.Input<List<AzureOperationalStoreParameters>?>?
  dataStoreParametersList,
}) {
  /// Typed view of [backupDatasourceParametersList].
  pulumi.Output<List<PolicyParametersBackupDatasourceParametersListUnion>?>?
  get backupDatasourceParametersListValue => backupDatasourceParametersList
      ?.toOutput()
      .apply<List<PolicyParametersBackupDatasourceParametersListUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<PolicyParametersBackupDatasourceParametersListUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    PolicyParametersBackupDatasourceParametersListUnion
                  >(
                    items,
                    PolicyParametersBackupDatasourceParametersListUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupDatasourceParametersList': ?backupDatasourceParametersList,
      'dataStoreParametersList':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureOperationalStoreParameters>,
            List<Map<String, dynamic>>
          >(
            dataStoreParametersList,
            (value) =>
                pulumi.Input.encodeList<
                  AzureOperationalStoreParameters,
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
          AzureOperationalStoreParameters.fromMap,
        ),
      ),
    );
  }
}

/// Typed variants selected by the 'objectType' wire property.
sealed class PolicyParametersBackupDatasourceParametersListUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PolicyParametersBackupDatasourceParametersListUnion item => item,
    BlobBackupDatasourceParameters item =>
      PolicyParametersBackupDatasourceParametersListUnionAsBlobBackupDatasourceParameters(
        item,
      ),
    KubernetesClusterBackupDatasourceParameters item =>
      PolicyParametersBackupDatasourceParametersListUnionAsKubernetesClusterBackupDatasourceParameters(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PolicyParametersBackupDatasourceParametersListUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PolicyParametersBackupDatasourceParametersListUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['objectType']) {
    'BlobBackupDatasourceParameters' =>
      PolicyParametersBackupDatasourceParametersListUnionAsBlobBackupDatasourceParameters(
        BlobBackupDatasourceParameters.fromMap(map),
      ),
    'KubernetesClusterBackupDatasourceParameters' =>
      PolicyParametersBackupDatasourceParametersListUnionAsKubernetesClusterBackupDatasourceParameters(
        KubernetesClusterBackupDatasourceParameters.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PolicyParametersBackupDatasourceParametersListUnion discriminator',
    ),
  };
}

final class const PolicyParametersBackupDatasourceParametersListUnionAsBlobBackupDatasourceParameters(
  final BlobBackupDatasourceParameters value,
) extends PolicyParametersBackupDatasourceParametersListUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'BlobBackupDatasourceParameters',
    ...value.toMap(),
  };
}

final class const PolicyParametersBackupDatasourceParametersListUnionAsKubernetesClusterBackupDatasourceParameters(
  final KubernetesClusterBackupDatasourceParameters value,
) extends PolicyParametersBackupDatasourceParametersListUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'KubernetesClusterBackupDatasourceParameters',
    ...value.toMap(),
  };
}
