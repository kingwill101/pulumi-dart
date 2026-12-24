// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterPscConfig({
  /// Create an instance that allows connections from Private Service Connect endpoints to the instance.
  required final pulumi.Input<bool> pscEnabled,

  /// The project number that needs to be allowlisted on the network attachment to enable outbound connectivity, if the network attachment is configured to ACCEPT_MANUAL connections.
  /// In case the network attachment is configured to ACCEPT_AUTOMATIC, this project number does not need to be allowlisted explicitly.
  required final pulumi.Input<int> serviceOwnedProjectNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pscEnabled': pscEnabled,
      'serviceOwnedProjectNumber': serviceOwnedProjectNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pscEnabled: pulumi.decodeInput(map['pscEnabled'], pulumi.decodeBool),
      serviceOwnedProjectNumber: pulumi.decodeInput(
        map['serviceOwnedProjectNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
