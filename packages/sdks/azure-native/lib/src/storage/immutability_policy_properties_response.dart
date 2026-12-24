// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_history_property_response.dart';

/// The properties of an ImmutabilityPolicy of a blob container.
class const ImmutabilityPolicyPropertiesResponse({
  /// This property can only be changed for unlocked time-based retention policies. When enabled, new blocks can be written to an append blob while maintaining immutability protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted. This property cannot be changed with ExtendImmutabilityPolicy API.
  final pulumi.Input<bool?>? allowProtectedAppendWrites,

  /// This property can only be changed for unlocked time-based retention policies. When enabled, new blocks can be written to both 'Append and Bock Blobs' while maintaining immutability protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted. This property cannot be changed with ExtendImmutabilityPolicy API. The 'allowProtectedAppendWrites' and 'allowProtectedAppendWritesAll' properties are mutually exclusive.
  final pulumi.Input<bool?>? allowProtectedAppendWritesAll,

  /// ImmutabilityPolicy Etag.
  required final pulumi.Input<String> etag,

  /// The immutability period for the blobs in the container since the policy creation, in days.
  final pulumi.Input<int?>? immutabilityPeriodSinceCreationInDays,

  /// The ImmutabilityPolicy state of a blob container, possible values include: Locked and Unlocked.
  required final pulumi.Input<String> state,

  /// The ImmutabilityPolicy update history of the blob container.
  required final pulumi.Input<List<UpdateHistoryPropertyResponse>>
  updateHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowProtectedAppendWrites': ?allowProtectedAppendWrites,
      'allowProtectedAppendWritesAll': ?allowProtectedAppendWritesAll,
      'etag': etag,
      'immutabilityPeriodSinceCreationInDays':
          ?immutabilityPeriodSinceCreationInDays,
      'state': state,
      'updateHistory':
          pulumi.Input.mapInputValue<
            List<UpdateHistoryPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            updateHistory,
            (value) =>
                pulumi.Input.encodeList<
                  UpdateHistoryPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowProtectedAppendWrites: pulumi.decodeOptionalInput(
        map['allowProtectedAppendWrites'],
        pulumi.decodeBool,
      ),
      allowProtectedAppendWritesAll: pulumi.decodeOptionalInput(
        map['allowProtectedAppendWritesAll'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      immutabilityPeriodSinceCreationInDays: pulumi.decodeOptionalInput(
        map['immutabilityPeriodSinceCreationInDays'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateHistory: pulumi.decodeInput(
        map['updateHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          UpdateHistoryPropertyResponse.fromMap,
        ),
      ),
    );
  }
}
