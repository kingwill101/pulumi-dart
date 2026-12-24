// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StorageBoxSnapshot resources.
class const StorageBoxSnapshotState({
  /// Description of the Storage Box Snapshot.
  final pulumi.Input<String?>? description,

  /// Whether the Storage Box Snapshot was created automatically.
  final pulumi.Input<bool?>? isAutomatic,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Storage Box Snapshot.
  final pulumi.Input<String?>? name,

  /// ID of the Storage Box.
  final pulumi.Input<int?>? storageBoxId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'isAutomatic': ?isAutomatic,
      'labels': ?labels,
      'name': ?name,
      'storageBoxId': ?storageBoxId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isAutomatic: pulumi.decodeOptionalInput(
        map['isAutomatic'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageBoxId: pulumi.decodeOptionalInput(
        map['storageBoxId'],
        pulumi.decodeInt,
      ),
    );
  }
}
