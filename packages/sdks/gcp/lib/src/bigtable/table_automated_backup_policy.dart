// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableAutomatedBackupPolicy({
  /// How frequently automated backups should occur.
  final pulumi.Input<String?>? frequency,

  /// A list of Cloud Bigtable zones where automated backups are allowed to be created. If empty, automated backups will be created in all zones of the instance. Locations are in the format projects/{project}/locations/{zone}. This field can only be set for tables in Enterprise Plus instances.
  final pulumi.Input<List<String>?>? locations,

  /// How long the automated backups should be retained.
  final pulumi.Input<String?>? retentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': ?frequency,
      'locations': ?locations,
      'retentionPeriod': ?retentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
