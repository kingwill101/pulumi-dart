// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMeshSpecServiceDiscovery({
  required final pulumi.Input<String> ipPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipPreference': ipPreference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipPreference: pulumi.decodeInput(
        map['ipPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
