// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An update history of the ImmutabilityPolicy of a blob container.
class const UpdateHistoryPropertyResponse({
  /// This property can only be changed for unlocked time-based retention policies. When enabled, new blocks can be written to an append blob while maintaining immutability protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted. This property cannot be changed with ExtendImmutabilityPolicy API.
  final pulumi.Input<bool?>? allowProtectedAppendWrites,

  /// This property can only be changed for unlocked time-based retention policies. When enabled, new blocks can be written to both 'Append and Bock Blobs' while maintaining immutability protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted. This property cannot be changed with ExtendImmutabilityPolicy API. The 'allowProtectedAppendWrites' and 'allowProtectedAppendWritesAll' properties are mutually exclusive.
  final pulumi.Input<bool?>? allowProtectedAppendWritesAll,

  /// The immutability period for the blobs in the container since the policy creation, in days.
  required final pulumi.Input<int> immutabilityPeriodSinceCreationInDays,

  /// Returns the Object ID of the user who updated the ImmutabilityPolicy.
  required final pulumi.Input<String> objectIdentifier,

  /// Returns the Tenant ID that issued the token for the user who updated the ImmutabilityPolicy.
  required final pulumi.Input<String> tenantId,

  /// Returns the date and time the ImmutabilityPolicy was updated.
  required final pulumi.Input<String> timestamp,

  /// The ImmutabilityPolicy update type of a blob container, possible values include: put, lock and extend.
  required final pulumi.Input<String> update,

  /// Returns the User Principal Name of the user who updated the ImmutabilityPolicy.
  required final pulumi.Input<String> upn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowProtectedAppendWrites': ?allowProtectedAppendWrites,
      'allowProtectedAppendWritesAll': ?allowProtectedAppendWritesAll,
      'immutabilityPeriodSinceCreationInDays':
          immutabilityPeriodSinceCreationInDays,
      'objectIdentifier': objectIdentifier,
      'tenantId': tenantId,
      'timestamp': timestamp,
      'update': update,
      'upn': upn,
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
      immutabilityPeriodSinceCreationInDays: pulumi.decodeInput(
        map['immutabilityPeriodSinceCreationInDays'],
        pulumi.decodeInt,
      ),
      objectIdentifier: pulumi.decodeInput(
        map['objectIdentifier'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
      update: pulumi.decodeInput(map['update'], pulumi.decodeString),
      upn: pulumi.decodeInput(map['upn'], pulumi.decodeString),
    );
  }
}
