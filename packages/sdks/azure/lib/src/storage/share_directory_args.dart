// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_share_directory_share_directory_args_doc}
/// The set of arguments for ShareDirectory.
/// {@endtemplate}
/// {@macro pulumi_storage_share_directory_share_directory_args_doc}
class const ShareDirectoryArgs({
  /// A mapping of metadata to assign to this Directory.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name (or path) of the Directory that should be created within this File Share. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? storageShareId,

  /// The Storage Share URL in which this file will be placed into. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageShareUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata': ?metadata,
      'name': ?name,
      'storageShareId': ?storageShareId,
      'storageShareUrl': ?storageShareUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageShareId: pulumi.decodeOptionalInput(
        map['storageShareId'],
        pulumi.decodeString,
      ),
      storageShareUrl: pulumi.decodeOptionalInput(
        map['storageShareUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
