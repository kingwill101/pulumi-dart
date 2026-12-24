// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_deployments_result_deployment.dart';

class const GetWorkersDeploymentsResult({
  required final pulumi.Input<List<GetWorkersDeploymentsResultDeployment>>
  deployments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployments':
          pulumi.Input.mapInputValue<
            List<GetWorkersDeploymentsResultDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersDeploymentsResultDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployments: pulumi.decodeInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersDeploymentsResultDeployment.fromMap,
        ),
      ),
    );
  }
}
