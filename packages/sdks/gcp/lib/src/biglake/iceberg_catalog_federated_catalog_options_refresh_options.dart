// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iceberg_catalog_federated_catalog_options_refresh_options_refresh_schedule.dart';
import 'iceberg_catalog_federated_catalog_options_refresh_options_refresh_scope.dart';

class const IcebergCatalogFederatedCatalogOptionsRefreshOptions({
  /// Schedule for periodic metadata refresh.
  /// Structure is documented below.
  final pulumi.Input<
    IcebergCatalogFederatedCatalogOptionsRefreshOptionsRefreshSchedule?
  >?
  refreshSchedule,

  /// Scope of metadata to synchronize from the remote catalog.
  /// Structure is documented below.
  final pulumi.Input<
    IcebergCatalogFederatedCatalogOptionsRefreshOptionsRefreshScope?
  >?
  refreshScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'refreshSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergCatalogFederatedCatalogOptionsRefreshOptionsRefreshSchedule,
            Map<String, dynamic>
          >(refreshSchedule, (value) => value.toMap()),
      'refreshScope':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergCatalogFederatedCatalogOptionsRefreshOptionsRefreshScope,
            Map<String, dynamic>
          >(refreshScope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      refreshSchedule: pulumi.decodeOptionalObjectInput(
        map['refreshSchedule'],
        IcebergCatalogFederatedCatalogOptionsRefreshOptionsRefreshSchedule
            .fromMap,
      ),
      refreshScope: pulumi.decodeOptionalObjectInput(
        map['refreshScope'],
        IcebergCatalogFederatedCatalogOptionsRefreshOptionsRefreshScope.fromMap,
      ),
    );
  }
}
