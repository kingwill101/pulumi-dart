// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bulk_insert_instance_resource.dart';
import 'queuing_policy.dart';

/// {@template pulumi_compute_alpha_zone_queued_resource_args_doc}
/// The set of arguments for ZoneQueuedResource.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_zone_queued_resource_args_doc}
class const ZoneQueuedResourceArgs({
  /// Specification of VM instances to create.
  final pulumi.Input<BulkInsertInstanceResource?>? bulkInsertInstanceResource,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Queuing parameters for the requested capacity.
  final pulumi.Input<QueuingPolicy?>? queuingPolicy,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bulkInsertInstanceResource':
          ?pulumi.Input.mapOptionalInputValue<
            BulkInsertInstanceResource,
            Map<String, dynamic>
          >(bulkInsertInstanceResource, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'project': ?project,
      'queuingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            QueuingPolicy,
            Map<String, dynamic>
          >(queuingPolicy, (value) => value.toMap()),
      'requestId': ?requestId,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bulkInsertInstanceResource: pulumi.decodeOptionalObjectInput(
        map['bulkInsertInstanceResource'],
        BulkInsertInstanceResource.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queuingPolicy: pulumi.decodeOptionalObjectInput(
        map['queuingPolicy'],
        QueuingPolicy.fromMap,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
