// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxDataviewSegmentConfiguration({
  /// Database path of the data that you want to place on each selected volume. Each segment must have a unique database path for each volume.
  required final pulumi.Input<List<String>> dbPaths,

  /// Enables on-demand caching on the selected database path when a particular file or a column of the database is accessed. When on demand caching is **True**, dataviews perform minimal loading of files on the filesystem as needed. When it is set to **False**, everything is cached. The default value is **False**.
  final pulumi.Input<bool?>? onDemand,

  /// Name of the volume that you want to attach to a dataview. This volume must be in the same availability zone as the dataview that you are attaching to.
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbPaths': dbPaths,
      'onDemand': ?onDemand,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbPaths: pulumi.decodeInput(
        map['dbPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      onDemand: pulumi.decodeOptionalInput(map['onDemand'], pulumi.decodeBool),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
