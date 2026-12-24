// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PscConfig contains PSC related configuration at a cluster level. NEXT ID: 2
class const PscConfig({
  /// Optional. Create an instance that allows connections from Private Service Connect endpoints to the instance.
  final pulumi.Input<bool?>? pscEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pscEnabled': ?pscEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pscEnabled: pulumi.decodeOptionalInput(
        map['pscEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
