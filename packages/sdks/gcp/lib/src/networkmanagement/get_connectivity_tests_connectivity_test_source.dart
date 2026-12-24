// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_tests_connectivity_test_source_app_engine_version.dart';
import 'get_connectivity_tests_connectivity_test_source_cloud_function.dart';
import 'get_connectivity_tests_connectivity_test_source_cloud_run_revision.dart';

class const GetConnectivityTestsConnectivityTestSource({
  /// An App Engine service version.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetConnectivityTestsConnectivityTestSourceAppEngineVersion>
  >
  appEngineVersions,

  /// A Cloud Function.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetConnectivityTestsConnectivityTestSourceCloudFunction>
  >
  cloudFunctions,

  /// A Cloud Run revision.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetConnectivityTestsConnectivityTestSourceCloudRunRevision>
  >
  cloudRunRevisions,

  /// A Cloud SQL instance URI.
  required final pulumi.Input<String> cloudSqlInstance,

  /// A cluster URI for Google Kubernetes Engine cluster control plane.
  required final pulumi.Input<String> gkeMasterCluster,

  /// A Compute Engine instance URI.
  required final pulumi.Input<String> instance,

  /// The IP address of the endpoint.
  required final pulumi.Input<String> ipAddress,

  /// A VPC network URI.
  required final pulumi.Input<String> network,

  /// Type of the network where the endpoint is located.
  required final pulumi.Input<String> networkType,

  /// The IP protocol port of the endpoint.
  required final pulumi.Input<int> port,

  /// Project ID where the endpoint is located.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appEngineVersions':
          pulumi.Input.mapInputValue<
            List<GetConnectivityTestsConnectivityTestSourceAppEngineVersion>,
            List<Map<String, dynamic>>
          >(
            appEngineVersions,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectivityTestsConnectivityTestSourceAppEngineVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudFunctions':
          pulumi.Input.mapInputValue<
            List<GetConnectivityTestsConnectivityTestSourceCloudFunction>,
            List<Map<String, dynamic>>
          >(
            cloudFunctions,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectivityTestsConnectivityTestSourceCloudFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudRunRevisions':
          pulumi.Input.mapInputValue<
            List<GetConnectivityTestsConnectivityTestSourceCloudRunRevision>,
            List<Map<String, dynamic>>
          >(
            cloudRunRevisions,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectivityTestsConnectivityTestSourceCloudRunRevision,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudSqlInstance': cloudSqlInstance,
      'gkeMasterCluster': gkeMasterCluster,
      'instance': instance,
      'ipAddress': ipAddress,
      'network': network,
      'networkType': networkType,
      'port': port,
      'projectId': projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appEngineVersions: pulumi.decodeInput(
        map['appEngineVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestsConnectivityTestSourceAppEngineVersion.fromMap,
        ),
      ),
      cloudFunctions: pulumi.decodeInput(
        map['cloudFunctions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestsConnectivityTestSourceCloudFunction.fromMap,
        ),
      ),
      cloudRunRevisions: pulumi.decodeInput(
        map['cloudRunRevisions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestsConnectivityTestSourceCloudRunRevision.fromMap,
        ),
      ),
      cloudSqlInstance: pulumi.decodeInput(
        map['cloudSqlInstance'],
        pulumi.decodeString,
      ),
      gkeMasterCluster: pulumi.decodeInput(
        map['gkeMasterCluster'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkType: pulumi.decodeInput(map['networkType'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
