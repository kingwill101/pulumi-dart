// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_aws.dart';
import 'connection_azure.dart';
import 'connection_cloud_resource.dart';
import 'connection_cloud_spanner.dart';
import 'connection_cloud_sql.dart';
import 'connection_configuration.dart';
import 'connection_salesforce_data_cloud.dart';
import 'connection_spark.dart';

/// Input properties used for looking up and filtering Connection resources.
class const ConnectionState({
  /// Connection properties specific to Amazon Web Services.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAws?>? aws,

  /// Container for connection properties specific to Azure.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAzure?>? azure,

  /// Container for connection properties for delegation of access to GCP resources.
  /// Structure is documented below.
  final pulumi.Input<ConnectionCloudResource?>? cloudResource,

  /// Connection properties specific to Cloud Spanner
  /// Structure is documented below.
  final pulumi.Input<ConnectionCloudSpanner?>? cloudSpanner,

  /// Connection properties specific to the Cloud SQL.
  /// Structure is documented below.
  final pulumi.Input<ConnectionCloudSql?>? cloudSql,

  /// Connector configuration. This is a generic configuration that is used to connect to
  /// external data sources such as AlloyDB, MySQL, and PostgreSQL using the BigQuery
  /// Connector framework.
  /// Structure is documented below.
  final pulumi.Input<ConnectionConfiguration?>? configuration,

  /// Optional connection id that should be assigned to the created connection.
  final pulumi.Input<String?>? connectionId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A descriptive description for the connection
  final pulumi.Input<String?>? description,

  /// A descriptive name for the connection
  final pulumi.Input<String?>? friendlyName,

  /// True if the connection has credential assigned.
  final pulumi.Input<bool?>? hasCredential,

  /// Optional. The Cloud KMS key that is used for encryption.
  /// Example: projects/[kmsProjectId]/locations/[region]/keyRings/[keyRegion]/cryptoKeys/[key]
  final pulumi.Input<String?>? kmsKeyName,

  /// The geographic location where the connection should reside.
  /// Cloud SQL instance must be in the same location as the connection
  /// with following exceptions: Cloud SQL us-central1 maps to BigQuery US, Cloud SQL europe-west1 maps to BigQuery EU.
  /// Examples: US, EU, asia-northeast1, us-central1, europe-west1.
  /// Spanner Connections same as spanner region
  /// AWS allowed regions are aws-us-east-1
  /// Azure allowed regions are azure-eastus2
  final pulumi.Input<String?>? location,

  /// The resource name of the connection in the form of:
  /// "projects/{project_id}/locations/{location_id}/connections/{connectionId}"
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Connection properties specific to Salesforce Data Cloud.
  /// This connection type is intended for use only by Salesforce partner projects.
  /// Structure is documented below.
  final pulumi.Input<ConnectionSalesforceDataCloud?>? salesforceDataCloud,

  /// Container for connection properties to execute stored procedures for Apache Spark. resources.
  /// Structure is documented below.
  final pulumi.Input<ConnectionSpark?>? spark,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aws':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAws,
            Map<String, dynamic>
          >(aws, (value) => value.toMap()),
      'azure':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAzure,
            Map<String, dynamic>
          >(azure, (value) => value.toMap()),
      'cloudResource':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionCloudResource,
            Map<String, dynamic>
          >(cloudResource, (value) => value.toMap()),
      'cloudSpanner':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionCloudSpanner,
            Map<String, dynamic>
          >(cloudSpanner, (value) => value.toMap()),
      'cloudSql':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionCloudSql,
            Map<String, dynamic>
          >(cloudSql, (value) => value.toMap()),
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'connectionId': ?connectionId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'hasCredential': ?hasCredential,
      'kmsKeyName': ?kmsKeyName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'salesforceDataCloud':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSalesforceDataCloud,
            Map<String, dynamic>
          >(salesforceDataCloud, (value) => value.toMap()),
      'spark':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSpark,
            Map<String, dynamic>
          >(spark, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aws: pulumi.decodeOptionalObjectInput(map['aws'], ConnectionAws.fromMap),
      azure: pulumi.decodeOptionalObjectInput(
        map['azure'],
        ConnectionAzure.fromMap,
      ),
      cloudResource: pulumi.decodeOptionalObjectInput(
        map['cloudResource'],
        ConnectionCloudResource.fromMap,
      ),
      cloudSpanner: pulumi.decodeOptionalObjectInput(
        map['cloudSpanner'],
        ConnectionCloudSpanner.fromMap,
      ),
      cloudSql: pulumi.decodeOptionalObjectInput(
        map['cloudSql'],
        ConnectionCloudSql.fromMap,
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ConnectionConfiguration.fromMap,
      ),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hasCredential: pulumi.decodeOptionalInput(
        map['hasCredential'],
        pulumi.decodeBool,
      ),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      salesforceDataCloud: pulumi.decodeOptionalObjectInput(
        map['salesforceDataCloud'],
        ConnectionSalesforceDataCloud.fromMap,
      ),
      spark: pulumi.decodeOptionalObjectInput(
        map['spark'],
        ConnectionSpark.fromMap,
      ),
    );
  }
}
