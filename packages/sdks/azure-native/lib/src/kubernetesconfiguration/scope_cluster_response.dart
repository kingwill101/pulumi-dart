// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies that the scope of the extension is Cluster
class const ScopeClusterResponse({
  /// Namespace where the extension Release must be placed, for a Cluster scoped extension.  If this namespace does not exist, it will be created
  final pulumi.Input<String?>? releaseNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'releaseNamespace': ?releaseNamespace};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      releaseNamespace: pulumi.decodeOptionalInput(
        map['releaseNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
