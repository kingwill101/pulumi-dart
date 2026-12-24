// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifying this parameter adds support for reliable collections
class const ReliableCollectionsRefResponse({
  /// False (the default) if ReliableCollections state is persisted to disk as usual. True if you do not want to persist state, in which case replication is still enabled and you can use ReliableCollections as distributed cache.
  final pulumi.Input<bool?>? doNotPersistState,

  /// Name of ReliableCollection resource. Right now it's not used and you can use any string.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doNotPersistState': ?doNotPersistState,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doNotPersistState: pulumi.decodeOptionalInput(
        map['doNotPersistState'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
