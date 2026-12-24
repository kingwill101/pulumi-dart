// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterTlsConfigTrustConfigCasConfig({
  /// The name of the CA pool to pull CA certificates from. The CA pool does not need to be in the same project or location as the Kafka cluster. Must be in the format `projects/PROJECT_ID/locations/LOCATION/caPools/CA_POOL_ID.
  required final pulumi.Input<String> caPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caPool': caPool};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(caPool: pulumi.decodeInput(map['caPool'], pulumi.decodeString));
  }
}
