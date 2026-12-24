import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_events_trigger_response.dart';
import 'blob_trigger_response.dart';
import 'chaining_trigger_response.dart';
import 'custom_events_trigger_response.dart';
import 'multiple_pipeline_trigger_response.dart';
import 'rerun_tumbling_window_trigger_response.dart';
import 'schedule_trigger_response.dart';
import 'system_data_response.dart';
import 'tumbling_window_trigger_response.dart';

/// Result data returned by getTrigger.
class const GetTriggerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Properties of the trigger.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetTriggerResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetTriggerResultPropertiesUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetTriggerResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetTriggerResultPropertiesUnion item => item,
    BlobEventsTriggerResponse item =>
      GetTriggerResultPropertiesUnionAsBlobEventsTriggerResponse(item),
    BlobTriggerResponse item =>
      GetTriggerResultPropertiesUnionAsBlobTriggerResponse(item),
    ChainingTriggerResponse item =>
      GetTriggerResultPropertiesUnionAsChainingTriggerResponse(item),
    CustomEventsTriggerResponse item =>
      GetTriggerResultPropertiesUnionAsCustomEventsTriggerResponse(item),
    MultiplePipelineTriggerResponse item =>
      GetTriggerResultPropertiesUnionAsMultiplePipelineTriggerResponse(item),
    RerunTumblingWindowTriggerResponse item =>
      GetTriggerResultPropertiesUnionAsRerunTumblingWindowTriggerResponse(item),
    ScheduleTriggerResponse item =>
      GetTriggerResultPropertiesUnionAsScheduleTriggerResponse(item),
    TumblingWindowTriggerResponse item =>
      GetTriggerResultPropertiesUnionAsTumblingWindowTriggerResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetTriggerResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException('Invalid GetTriggerResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'BlobEventsTrigger' =>
      GetTriggerResultPropertiesUnionAsBlobEventsTriggerResponse(
        BlobEventsTriggerResponse.fromMap(map),
      ),
    'BlobTrigger' => GetTriggerResultPropertiesUnionAsBlobTriggerResponse(
      BlobTriggerResponse.fromMap(map),
    ),
    'ChainingTrigger' =>
      GetTriggerResultPropertiesUnionAsChainingTriggerResponse(
        ChainingTriggerResponse.fromMap(map),
      ),
    'CustomEventsTrigger' =>
      GetTriggerResultPropertiesUnionAsCustomEventsTriggerResponse(
        CustomEventsTriggerResponse.fromMap(map),
      ),
    'MultiplePipelineTrigger' =>
      GetTriggerResultPropertiesUnionAsMultiplePipelineTriggerResponse(
        MultiplePipelineTriggerResponse.fromMap(map),
      ),
    'RerunTumblingWindowTrigger' =>
      GetTriggerResultPropertiesUnionAsRerunTumblingWindowTriggerResponse(
        RerunTumblingWindowTriggerResponse.fromMap(map),
      ),
    'ScheduleTrigger' =>
      GetTriggerResultPropertiesUnionAsScheduleTriggerResponse(
        ScheduleTriggerResponse.fromMap(map),
      ),
    'TumblingWindowTrigger' =>
      GetTriggerResultPropertiesUnionAsTumblingWindowTriggerResponse(
        TumblingWindowTriggerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetTriggerResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetTriggerResultPropertiesUnionAsBlobEventsTriggerResponse(
  final BlobEventsTriggerResponse value,
) extends GetTriggerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'BlobEventsTrigger',
    ...value.toMap(),
  };
}

final class const GetTriggerResultPropertiesUnionAsBlobTriggerResponse(
  final BlobTriggerResponse value,
) extends GetTriggerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BlobTrigger', ...value.toMap()};
}

final class const GetTriggerResultPropertiesUnionAsChainingTriggerResponse(
  final ChainingTriggerResponse value,
) extends GetTriggerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ChainingTrigger', ...value.toMap()};
}

final class const GetTriggerResultPropertiesUnionAsCustomEventsTriggerResponse(
  final CustomEventsTriggerResponse value,
) extends GetTriggerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CustomEventsTrigger',
    ...value.toMap(),
  };
}

final class const GetTriggerResultPropertiesUnionAsMultiplePipelineTriggerResponse(
  final MultiplePipelineTriggerResponse value,
) extends GetTriggerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MultiplePipelineTrigger',
    ...value.toMap(),
  };
}

final class const GetTriggerResultPropertiesUnionAsRerunTumblingWindowTriggerResponse(
  final RerunTumblingWindowTriggerResponse value,
) extends GetTriggerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RerunTumblingWindowTrigger',
    ...value.toMap(),
  };
}

final class const GetTriggerResultPropertiesUnionAsScheduleTriggerResponse(
  final ScheduleTriggerResponse value,
) extends GetTriggerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ScheduleTrigger', ...value.toMap()};
}

final class const GetTriggerResultPropertiesUnionAsTumblingWindowTriggerResponse(
  final TumblingWindowTriggerResponse value,
) extends GetTriggerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TumblingWindowTrigger',
    ...value.toMap(),
  };
}
