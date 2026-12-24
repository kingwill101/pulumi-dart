// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AadConfigurationResponse({
  /// The list of Azure Active Directory group object IDs that will have an administrative role on the Kubernetes cluster.
  required final pulumi.Input<List<String>> adminGroupObjectIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'adminGroupObjectIds': adminGroupObjectIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminGroupObjectIds: pulumi.decodeInput(
        map['adminGroupObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
