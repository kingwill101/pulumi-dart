// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to an asset via its path in a datastore.
class const DataPathAssetReferenceResponse({
  /// ARM resource ID of the datastore where the asset is located.
  final pulumi.Input<String?>? datastoreId,

  /// The path of the file/directory in the datastore.
  final pulumi.Input<String?>? path,

  /// Enum to determine which reference method to use for an asset.
  /// Expected value is 'DataPath'.
  required final pulumi.Input<String> referenceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastoreId': ?datastoreId,
      'path': ?path,
      'referenceType': referenceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastoreId: pulumi.decodeOptionalInput(
        map['datastoreId'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      referenceType: pulumi.decodeInput(
        map['referenceType'],
        pulumi.decodeString,
      ),
    );
  }
}
