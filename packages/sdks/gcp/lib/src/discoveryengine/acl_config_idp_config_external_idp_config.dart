// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AclConfigIdpConfigExternalIdpConfig({
  /// Workforce pool name: "locations/global/workforcePools/pool_id"
  final pulumi.Input<String?>? workforcePoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workforcePoolName': ?workforcePoolName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workforcePoolName: pulumi.decodeOptionalInput(
        map['workforcePoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
