// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_organization_big_query_export_args_doc}
/// Arguments for getOrganizationBigQueryExport.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_organization_big_query_export_args_doc}
class const GetOrganizationBigQueryExportArgs({
  required final pulumi.Input<String> bigQueryExportId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryExportId': bigQueryExportId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryExportId: pulumi.decodeInput(
        map['bigQueryExportId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
