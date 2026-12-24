// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options for the Geth execution client. See [Command-line Options](https://geth.ethereum.org/docs/fundamentals/command-line-options) for more details.
class const GethDetailsResponse({
  /// Immutable. Blockchain garbage collection mode.
  required final pulumi.Input<String> garbageCollectionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'garbageCollectionMode': garbageCollectionMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      garbageCollectionMode: pulumi.decodeInput(
        map['garbageCollectionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
