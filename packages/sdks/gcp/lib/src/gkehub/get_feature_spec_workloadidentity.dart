// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureSpecWorkloadidentity({
  /// Pool to be used for Workload Identity. This pool in trust-domain mode is used with Fleet Tenancy, so that sameness can be enforced. ex: projects/example/locations/global/workloadidentitypools/custompool
  required final pulumi.Input<String> scopeTenancyPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scopeTenancyPool': scopeTenancyPool};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scopeTenancyPool: pulumi.decodeInput(
        map['scopeTenancyPool'],
        pulumi.decodeString,
      ),
    );
  }
}
