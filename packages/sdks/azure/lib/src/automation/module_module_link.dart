// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'module_module_link_hash.dart';

class const ModuleModuleLink({
  /// A `hash` block as defined below.
  final pulumi.Input<ModuleModuleLinkHash?>? hash,

  /// The URI of the module content (zip or nupkg).
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hash':
          ?pulumi.Input.mapOptionalInputValue<
            ModuleModuleLinkHash,
            Map<String, dynamic>
          >(hash, (value) => value.toMap()),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hash: pulumi.decodeOptionalObjectInput(
        map['hash'],
        ModuleModuleLinkHash.fromMap,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
