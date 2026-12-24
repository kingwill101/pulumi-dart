// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a shared resource.
class const StorageDataShareAssetResponse({
  /// Source Path to be shared. It can be a folder or a blob.
  /// The asset path should contain container name followed by path within the container, e.g. /container1/logs/external.
  required final pulumi.Input<String> assetPath,

  /// Consumer visible name of the original path.
  required final pulumi.Input<String> displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetPath': assetPath,
      'displayName': displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetPath: pulumi.decodeInput(map['assetPath'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
    );
  }
}
