// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_snapshot_schedule.dart';

/// {@template pulumi_datashare_share_share_args_doc}
/// The set of arguments for Share.
/// {@endtemplate}
/// {@macro pulumi_datashare_share_share_args_doc}
class const ShareArgs({
  /// The ID of the Data Share account in which the Data Share is created. Changing this forces a new Data Share to be created.
  required final pulumi.Input<String> accountId,

  /// The Data Share's description.
  final pulumi.Input<String?>? description,

  /// The kind of the Data Share. Possible values are `CopyBased` and `InPlace`. Changing this forces a new Data Share to be created.
  required final pulumi.Input<String> kind,

  /// The name which should be used for this Data Share. Changing this forces a new Data Share to be created.
  final pulumi.Input<String?>? name,

  /// A `snapshotSchedule` block as defined below.
  final pulumi.Input<ShareSnapshotSchedule?>? snapshotSchedule,

  /// The terms of the Data Share.
  final pulumi.Input<String?>? terms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'kind': kind,
      'name': ?name,
      'snapshotSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ShareSnapshotSchedule,
            Map<String, dynamic>
          >(snapshotSchedule, (value) => value.toMap()),
      'terms': ?terms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      snapshotSchedule: pulumi.decodeOptionalObjectInput(
        map['snapshotSchedule'],
        ShareSnapshotSchedule.fromMap,
      ),
      terms: pulumi.decodeOptionalInput(map['terms'], pulumi.decodeString),
    );
  }
}
