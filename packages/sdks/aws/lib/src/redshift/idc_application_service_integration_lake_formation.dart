// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'idc_application_service_integration_lake_formation_lake_formation_query.dart';

class const IdcApplicationServiceIntegrationLakeFormation({
  /// Lake Formation scope.
  final pulumi.Input<
    IdcApplicationServiceIntegrationLakeFormationLakeFormationQuery?
  >?
  lakeFormationQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lakeFormationQuery':
          ?pulumi.Input.mapOptionalInputValue<
            IdcApplicationServiceIntegrationLakeFormationLakeFormationQuery,
            Map<String, dynamic>
          >(lakeFormationQuery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lakeFormationQuery: pulumi.decodeOptionalObjectInput(
        map['lakeFormationQuery'],
        IdcApplicationServiceIntegrationLakeFormationLakeFormationQuery.fromMap,
      ),
    );
  }
}
