// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_cloud_deployment_response.dart';
import 'elastic_cloud_user_response.dart';

/// Elastic Resource Properties.
class const ElasticPropertiesResponse({
  /// Details of the elastic cloud deployment.
  final pulumi.Input<ElasticCloudDeploymentResponse?>? elasticCloudDeployment,

  /// Details of the user's elastic account.
  final pulumi.Input<ElasticCloudUserResponse?>? elasticCloudUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticCloudDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticCloudDeploymentResponse,
            Map<String, dynamic>
          >(elasticCloudDeployment, (value) => value.toMap()),
      'elasticCloudUser':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticCloudUserResponse,
            Map<String, dynamic>
          >(elasticCloudUser, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticCloudDeployment: pulumi.decodeOptionalObjectInput(
        map['elasticCloudDeployment'],
        ElasticCloudDeploymentResponse.fromMap,
      ),
      elasticCloudUser: pulumi.decodeOptionalObjectInput(
        map['elasticCloudUser'],
        ElasticCloudUserResponse.fromMap,
      ),
    );
  }
}
