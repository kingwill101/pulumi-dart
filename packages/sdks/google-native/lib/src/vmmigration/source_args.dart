// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_source_details.dart';
import 'azure_source_details.dart';
import 'encryption.dart';
import 'vmware_source_details.dart';

/// {@template pulumi_vmmigration_v1_source_args_doc}
/// The set of arguments for Source.
/// {@endtemplate}
/// {@macro pulumi_vmmigration_v1_source_args_doc}
class const SourceArgs({
  /// AWS type source details.
  final pulumi.Input<AwsSourceDetails?>? aws,

  /// Azure type source details.
  final pulumi.Input<AzureSourceDetails?>? azure,

  /// User-provided description of the source.
  final pulumi.Input<String?>? description,

  /// Optional. Immutable. The encryption details of the source data stored by the service.
  final pulumi.Input<Encryption?>? encryption,

  /// The labels of the source.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Required. The source identifier.
  required final pulumi.Input<String> sourceId,

  /// Vmware type source details.
  final pulumi.Input<VmwareSourceDetails?>? vmware,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aws':
          ?pulumi.Input.mapOptionalInputValue<
            AwsSourceDetails,
            Map<String, dynamic>
          >(aws, (value) => value.toMap()),
      'azure':
          ?pulumi.Input.mapOptionalInputValue<
            AzureSourceDetails,
            Map<String, dynamic>
          >(azure, (value) => value.toMap()),
      'description': ?description,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'requestId': ?requestId,
      'sourceId': sourceId,
      'vmware':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareSourceDetails,
            Map<String, dynamic>
          >(vmware, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aws: pulumi.decodeOptionalObjectInput(
        map['aws'],
        AwsSourceDetails.fromMap,
      ),
      azure: pulumi.decodeOptionalObjectInput(
        map['azure'],
        AzureSourceDetails.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      vmware: pulumi.decodeOptionalObjectInput(
        map['vmware'],
        VmwareSourceDetails.fromMap,
      ),
    );
  }
}
