// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Version contains structured information about the version of a package.
class const VersionResponse({
  /// Used to correct mistakes in the version numbering scheme.
  required final pulumi.Input<int> epoch,

  /// Human readable version string. This string is of the form :- and is only set when kind is NORMAL.
  required final pulumi.Input<String> fullName,

  /// Whether this version is specifying part of an inclusive range. Grafeas does not have the capability to specify version ranges; instead we have fields that specify start version and end versions. At times this is insufficient - we also need to specify whether the version is included in the range or is excluded from the range. This boolean is expected to be set to true when the version is included in a range.
  required final pulumi.Input<bool> inclusive,

  /// Distinguishes between sentinel MIN/MAX versions and normal versions.
  required final pulumi.Input<String> kind,

  /// Required only when version kind is NORMAL. The main part of the version name.
  required final pulumi.Input<String> name,

  /// The iteration of the package build from the above version.
  required final pulumi.Input<String> revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'epoch': epoch,
      'fullName': fullName,
      'inclusive': inclusive,
      'kind': kind,
      'name': name,
      'revision': revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      epoch: pulumi.decodeInput(map['epoch'], pulumi.decodeInt),
      fullName: pulumi.decodeInput(map['fullName'], pulumi.decodeString),
      inclusive: pulumi.decodeInput(map['inclusive'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
    );
  }
}
