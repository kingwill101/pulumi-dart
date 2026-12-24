import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_migrationcenter_v1alpha1_args.dart';
import 'report_summary_response_migrationcenter_v1alpha1.dart';

/// Creates a report.
/// Auto-naming is currently not supported for this resource.
class ReportMigrationcenterV1alpha1 extends pulumi.CustomResource {
  /// Creation timestamp.
  late final pulumi.Output<String> createTime;

  /// Free-text description.
  late final pulumi.Output<String> description;

  /// User-friendly display name. Maximum length is 63 characters.
  late final pulumi.Output<String> displayName;
  late final pulumi.Output<String> location;

  /// Name of resource.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;
  late final pulumi.Output<String> reportConfigId;

  /// Required. User specified id for the report. It will become the last component of the report name. The id must be unique within the project, must conform with RFC-1034, is restricted to lower-cased letters, and has a maximum length of 63 characters. The id must match the regular expression: [a-z]([a-z0-9-]{0,61}[a-z0-9])?.
  late final pulumi.Output<String> reportId;

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  late final pulumi.Output<String?> requestId;

  /// Report creation state.
  late final pulumi.Output<String> state;

  /// Summary view of the Report.
  late final pulumi.Output<ReportSummaryResponseMigrationcenterV1alpha1>
  summary;

  /// Report type.
  late final pulumi.Output<String> type;

  /// Last update timestamp.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [ReportMigrationcenterV1alpha1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ReportMigrationcenterV1alpha1]. {@macro pulumi_migrationcenter_v1alpha1_report_migrationcenter_v1alpha1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ReportMigrationcenterV1alpha1(
    String name, {
    ReportMigrationcenterV1alpha1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:migrationcenter/v1alpha1:Report',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'location',
             'project',
             'reportConfigId',
             'reportId',
           ],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    reportConfigId = registerOutput<String>('reportConfigId');
    reportId = registerOutput<String>('reportId');
    requestId = registerOutput<String?>('requestId');
    state = registerOutput<String>('state');
    summary = registerOutput<ReportSummaryResponseMigrationcenterV1alpha1>(
      'summary',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ReportSummaryResponseMigrationcenterV1alpha1.fromMap,
      ),
    );
    type = registerOutput<String>('type');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [ReportMigrationcenterV1alpha1] resource.
  ReportMigrationcenterV1alpha1.reference(String urn)
    : super(
        'google-native:migrationcenter/v1alpha1:Report',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    reportConfigId = registerOutput<String>('reportConfigId');
    reportId = registerOutput<String>('reportId');
    requestId = registerOutput<String?>('requestId');
    state = registerOutput<String>('state');
    summary = registerOutput<ReportSummaryResponseMigrationcenterV1alpha1>(
      'summary',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ReportSummaryResponseMigrationcenterV1alpha1.fromMap,
      ),
    );
    type = registerOutput<String>('type');
    updateTime = registerOutput<String>('updateTime');
  }
}
