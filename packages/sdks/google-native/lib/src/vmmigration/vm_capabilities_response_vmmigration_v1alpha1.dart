// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Migrating VM source information about the VM capabilities needed for some Compute Engine features.
class const VmCapabilitiesResponseVmmigrationV1alpha1({
  /// The last time OS capabilities list was updated.
  required final pulumi.Input<String> lastOsCapabilitiesUpdateTime,

  /// Unordered list. List of certain VM OS capabilities needed for some Compute Engine features.
  required final pulumi.Input<List<String>> osCapabilities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastOsCapabilitiesUpdateTime': lastOsCapabilitiesUpdateTime,
      'osCapabilities': osCapabilities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastOsCapabilitiesUpdateTime: pulumi.decodeInput(
        map['lastOsCapabilitiesUpdateTime'],
        pulumi.decodeString,
      ),
      osCapabilities: pulumi.decodeInput(
        map['osCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
