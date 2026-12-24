// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountBackup({
  /// The interval in minutes between two backups. Possible values are between 60 and 1440. Defaults to `240`.
  final pulumi.Input<int?>? intervalInMinutes,

  /// The time in hours that each backup is retained. Possible values are between 8 and 720. Defaults to `8`.
  final pulumi.Input<int?>? retentionInHours,

  /// The storage redundancy is used to indicate the type of backup residency. Possible values are `Geo`, `Local` and `Zone`. Defaults to `Geo`.
  ///
  /// &gt; **Note:** You can only configure `intervalInMinutes`, `retentionInHours` and `storageRedundancy` when the `type` field is set to `Periodic`.
  final pulumi.Input<String?>? storageRedundancy,

  /// The continuous backup tier. Possible values are `Continuous7Days` and `Continuous30Days`.
  final pulumi.Input<String?>? tier,

  /// The type of the `backup`. Possible values are `Continuous` and `Periodic`.
  ///
  /// &gt; **Note:** Migration of `Periodic` to `Continuous` is one-way, changing `Continuous` to `Periodic` forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalInMinutes': ?intervalInMinutes,
      'retentionInHours': ?retentionInHours,
      'storageRedundancy': ?storageRedundancy,
      'tier': ?tier,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalInMinutes: pulumi.decodeOptionalInput(
        map['intervalInMinutes'],
        pulumi.decodeInt,
      ),
      retentionInHours: pulumi.decodeOptionalInput(
        map['retentionInHours'],
        pulumi.decodeInt,
      ),
      storageRedundancy: pulumi.decodeOptionalInput(
        map['storageRedundancy'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
