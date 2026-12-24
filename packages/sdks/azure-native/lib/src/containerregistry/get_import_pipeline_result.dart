// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties_response.dart';
import 'import_pipeline_source_properties_response.dart';
import 'pipeline_trigger_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getImportPipeline.
class const GetImportPipelineResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource ID.
  final String? id,

  /// The identity of the import pipeline.
  final IdentityPropertiesResponse? identity,

  /// The location of the import pipeline.
  final String? location,

  /// The name of the resource.
  final String? name,

  /// The list of all options configured for the pipeline.
  final List<String>? options,

  /// The provisioning state of the pipeline at the time the operation was called.
  final String? provisioningState,

  /// The source properties of the import pipeline.
  final ImportPipelineSourcePropertiesResponse? source,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The properties that describe the trigger of the import pipeline.
  final PipelineTriggerPropertiesResponse? trigger,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'options': ?options,
      'provisioningState': ?provisioningState,
      'source': ?source?.toMap(),
      'systemData': ?systemData?.toMap(),
      'trigger': ?trigger?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptional(
        map['options'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeNullableObject(
        map['source'],
        ImportPipelineSourcePropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      trigger: pulumi.decodeNullableObject(
        map['trigger'],
        PipelineTriggerPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
