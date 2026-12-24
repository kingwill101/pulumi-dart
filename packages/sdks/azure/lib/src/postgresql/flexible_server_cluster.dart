// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleServerCluster({
  /// The default database name to be created. Changing this forces a new PostgreSQL Flexible Server to be created.
  final pulumi.Input<String?>? defaultDatabaseName,

  /// The number of nodes in the cluster. Must be at least `1` and no greater than `32`.
  ///
  /// &gt; **Note:** The maximum supported cluster size is currently 20 nodes. Support for up to 32 nodes will be available in the near future.
  ///
  /// &gt; **Note:** Cluster support is only available for PostgreSQL version 17 and above, and is not supported when `createMode` is set to anything other than `Default`.
  ///
  /// &gt; **Note:** The cluster `size` can only be increased, not decreased. Attempting to reduce the cluster size will result in an error.
  required final pulumi.Input<int> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDatabaseName': ?defaultDatabaseName,
      'size': size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDatabaseName: pulumi.decodeOptionalInput(
        map['defaultDatabaseName'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
    );
  }
}
