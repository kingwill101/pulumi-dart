import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_security_report_metadata_response.dart';
import 'google_cloud_apigee_v1_security_report_result_metadata_response.dart';
import 'security_report_args.dart';

/// Submit a report request to be processed in the background. If the submission succeeds, the API returns a 200 status and an ID that refer to the report request. In addition to the HTTP status 200, the `state` of "enqueued" means that the request succeeded.
/// Auto-naming is currently not supported for this resource.
/// Note - this resource's API doesn't support deletion. When deleted, the resource will persist
/// on Google Cloud even though it will be deleted from Pulumi state.
class SecurityReport extends pulumi.CustomResource {
  /// Creation time of the query.
  late final pulumi.Output<String> created;

  /// Display Name specified by the user.
  late final pulumi.Output<String> displayName;

  /// Hostname is available only when query is executed at host level.
  late final pulumi.Output<String> envgroupHostname;
  late final pulumi.Output<String> environmentId;

  /// Error is set when query fails.
  late final pulumi.Output<String> error;

  /// ExecutionTime is available only after the query is completed.
  late final pulumi.Output<String> executionTime;
  late final pulumi.Output<String> organizationId;

  /// Contains information like metrics, dimenstions etc of the Security Report.
  late final pulumi.Output<GoogleCloudApigeeV1SecurityReportMetadataResponse>
  queryParams;

  /// Report Definition ID.
  late final pulumi.Output<String> reportDefinitionId;

  /// Result is available only after the query is completed.
  late final pulumi.Output<
    GoogleCloudApigeeV1SecurityReportResultMetadataResponse
  >
  result;

  /// ResultFileSize is available only after the query is completed.
  late final pulumi.Output<String> resultFileSize;

  /// ResultRows is available only after the query is completed.
  late final pulumi.Output<String> resultRows;

  /// Self link of the query. Example: `/organizations/myorg/environments/myenv/securityReports/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd` or following format if query is running at host level: `/organizations/myorg/hostSecurityReports/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd`
  late final pulumi.Output<String> self;

  /// Query state could be "enqueued", "running", "completed", "expired" and "failed".
  late final pulumi.Output<String> state;

  /// Last updated timestamp for the query.
  late final pulumi.Output<String> updated;

  /// Creates a new [SecurityReport].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [SecurityReport]. {@macro pulumi_apigee_v1_security_report_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  SecurityReport(
    String name, {
    SecurityReportArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:apigee/v1:SecurityReport',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['environmentId', 'organizationId'],
         ).merge(options),
       ) {
    created = registerOutput<String>('created');
    displayName = registerOutput<String>('displayName');
    envgroupHostname = registerOutput<String>('envgroupHostname');
    environmentId = registerOutput<String>('environmentId');
    error = registerOutput<String>('error');
    executionTime = registerOutput<String>('executionTime');
    organizationId = registerOutput<String>('organizationId');
    queryParams =
        registerOutput<GoogleCloudApigeeV1SecurityReportMetadataResponse>(
          'queryParams',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudApigeeV1SecurityReportMetadataResponse.fromMap,
          ),
        );
    reportDefinitionId = registerOutput<String>('reportDefinitionId');
    result =
        registerOutput<GoogleCloudApigeeV1SecurityReportResultMetadataResponse>(
          'result',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudApigeeV1SecurityReportResultMetadataResponse.fromMap,
          ),
        );
    resultFileSize = registerOutput<String>('resultFileSize');
    resultRows = registerOutput<String>('resultRows');
    self = registerOutput<String>('self');
    state = registerOutput<String>('state');
    updated = registerOutput<String>('updated');
  }

  /// Creates a typed reference to an existing [SecurityReport] resource.
  SecurityReport.reference(String urn)
    : super(
        'google-native:apigee/v1:SecurityReport',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    created = registerOutput<String>('created');
    displayName = registerOutput<String>('displayName');
    envgroupHostname = registerOutput<String>('envgroupHostname');
    environmentId = registerOutput<String>('environmentId');
    error = registerOutput<String>('error');
    executionTime = registerOutput<String>('executionTime');
    organizationId = registerOutput<String>('organizationId');
    queryParams =
        registerOutput<GoogleCloudApigeeV1SecurityReportMetadataResponse>(
          'queryParams',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudApigeeV1SecurityReportMetadataResponse.fromMap,
          ),
        );
    reportDefinitionId = registerOutput<String>('reportDefinitionId');
    result =
        registerOutput<GoogleCloudApigeeV1SecurityReportResultMetadataResponse>(
          'result',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudApigeeV1SecurityReportResultMetadataResponse.fromMap,
          ),
        );
    resultFileSize = registerOutput<String>('resultFileSize');
    resultRows = registerOutput<String>('resultRows');
    self = registerOutput<String>('self');
    state = registerOutput<String>('state');
    updated = registerOutput<String>('updated');
  }
}
