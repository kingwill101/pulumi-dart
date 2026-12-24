// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicIngestionDataSourceSettingsAzureEventHubs({
  /// The Azure event hub client ID to use for ingestion.
  final pulumi.Input<String?>? clientId,

  /// The Azure event hub to ingest data from.
  final pulumi.Input<String?>? eventHub,

  /// The GCP service account to be used for Federated Identity authentication
  /// with Azure (via a `AssumeRoleWithWebIdentity` call for the provided
  /// role).
  final pulumi.Input<String?>? gcpServiceAccount,

  /// The Azure event hub namespace to ingest data from.
  final pulumi.Input<String?>? namespace,

  /// The name of the resource group within an Azure subscription.
  final pulumi.Input<String?>? resourceGroup,

  /// The Azure event hub subscription ID to use for ingestion.
  final pulumi.Input<String?>? subscriptionId,

  /// The Azure event hub tenant ID to use for ingestion.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'eventHub': ?eventHub,
      'gcpServiceAccount': ?gcpServiceAccount,
      'namespace': ?namespace,
      'resourceGroup': ?resourceGroup,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      eventHub: pulumi.decodeOptionalInput(
        map['eventHub'],
        pulumi.decodeString,
      ),
      gcpServiceAccount: pulumi.decodeOptionalInput(
        map['gcpServiceAccount'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
