// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'periodic_timer_source_info_response.dart';
import 'role_sink_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPeriodicTimerEventTrigger.
class const GetPeriodicTimerEventTriggerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A custom context tag typically used to correlate the trigger against its usage. For example, if a periodic timer trigger is intended for certain specific IoT modules in the device, the tag can be the name or the image URL of the module.
  final String? customContextTag,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// Trigger Kind.
  /// Expected value is 'PeriodicTimerEvent'.
  final String? kind,

  /// The object name.
  final String? name,

  /// Role Sink information.
  final RoleSinkInfoResponse? sinkInfo,

  /// Periodic timer details.
  final PeriodicTimerSourceInfoResponse? sourceInfo,

  /// Metadata pertaining to creation and last modification of Trigger
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customContextTag': ?customContextTag,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'sinkInfo': ?sinkInfo?.toMap(),
      'sourceInfo': ?sourceInfo?.toMap(),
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
      customContextTag: pulumi.decodeOptional(
        map['customContextTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sinkInfo: pulumi.decodeNullableObject(
        map['sinkInfo'],
        RoleSinkInfoResponse.fromMap,
      ),
      sourceInfo: pulumi.decodeNullableObject(
        map['sourceInfo'],
        PeriodicTimerSourceInfoResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
