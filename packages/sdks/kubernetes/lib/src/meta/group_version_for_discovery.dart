// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GroupVersion contains the "group/version" and "version" string of a version. It is made a struct to keep extensibility.
class const GroupVersionForDiscovery({
  /// groupVersion specifies the API group and version in the form "group/version"
  required final pulumi.Input<String> groupVersion,

  /// version specifies the version in the form of "version". This is to save the clients the trouble of splitting the GroupVersion.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupVersion': groupVersion, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupVersion: pulumi.decodeInput(
        map['groupVersion'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
