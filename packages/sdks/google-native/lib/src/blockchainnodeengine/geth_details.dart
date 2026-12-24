// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geth_details_garbage_collection_mode.dart';

/// Options for the Geth execution client. See [Command-line Options](https://geth.ethereum.org/docs/fundamentals/command-line-options) for more details.
class const GethDetails({
  /// Immutable. Blockchain garbage collection mode.
  final pulumi.Input<GethDetailsGarbageCollectionMode?>? garbageCollectionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'garbageCollectionMode':
          ?pulumi.Input.mapOptionalInputValue<
            GethDetailsGarbageCollectionMode,
            String
          >(garbageCollectionMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      garbageCollectionMode: pulumi.decodeEnumOptionalInput(
        map['garbageCollectionMode'],
        GethDetailsGarbageCollectionMode.fromValue,
      ),
    );
  }
}
