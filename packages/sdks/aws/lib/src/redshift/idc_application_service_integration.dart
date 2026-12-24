// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'idc_application_service_integration_lake_formation.dart';
import 'idc_application_service_integration_redshift.dart';
import 'idc_application_service_integration_s3_access_grants.dart';

class const IdcApplicationServiceIntegration({
  /// List of scopes set up for Lake Formation integration. Refer to the lakeFormation documentation for more details.
  final pulumi.Input<IdcApplicationServiceIntegrationLakeFormation?>?
  lakeFormation,

  /// List of scopes set up for Redshift integration. Refer to the redshift documentation for more details.
  final pulumi.Input<IdcApplicationServiceIntegrationRedshift?>? redshift,

  /// List of scopes set up for S3 Access Grants integration. Refer to the s3AccessGrants documentation for more details.
  final pulumi.Input<IdcApplicationServiceIntegrationS3AccessGrants?>?
  s3AccessGrants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lakeFormation':
          ?pulumi.Input.mapOptionalInputValue<
            IdcApplicationServiceIntegrationLakeFormation,
            Map<String, dynamic>
          >(lakeFormation, (value) => value.toMap()),
      'redshift':
          ?pulumi.Input.mapOptionalInputValue<
            IdcApplicationServiceIntegrationRedshift,
            Map<String, dynamic>
          >(redshift, (value) => value.toMap()),
      's3AccessGrants':
          ?pulumi.Input.mapOptionalInputValue<
            IdcApplicationServiceIntegrationS3AccessGrants,
            Map<String, dynamic>
          >(s3AccessGrants, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lakeFormation: pulumi.decodeOptionalObjectInput(
        map['lakeFormation'],
        IdcApplicationServiceIntegrationLakeFormation.fromMap,
      ),
      redshift: pulumi.decodeOptionalObjectInput(
        map['redshift'],
        IdcApplicationServiceIntegrationRedshift.fromMap,
      ),
      s3AccessGrants: pulumi.decodeOptionalObjectInput(
        map['s3AccessGrants'],
        IdcApplicationServiceIntegrationS3AccessGrants.fromMap,
      ),
    );
  }
}
