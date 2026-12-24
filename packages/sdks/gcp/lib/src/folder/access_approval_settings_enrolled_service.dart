// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessApprovalSettingsEnrolledService({
  /// The product for which Access Approval will be enrolled. Allowed values are listed (case-sensitive):
  /// * all
  /// * App Engine
  /// * BigQuery
  /// * Cloud Bigtable
  /// * Cloud Key Management Service
  /// * Compute Engine
  /// * Cloud Dataflow
  /// * Cloud Identity and Access Management
  /// * Cloud Pub/Sub
  /// * Cloud Storage
  /// * Persistent Disk
  /// Note: These values are supported as input, but considered a legacy format:
  /// * all
  /// * appengine.googleapis.com
  /// * bigquery.googleapis.com
  /// * bigtable.googleapis.com
  /// * cloudkms.googleapis.com
  /// * compute.googleapis.com
  /// * dataflow.googleapis.com
  /// * iam.googleapis.com
  /// * pubsub.googleapis.com
  /// * storage.googleapis.com
  required final pulumi.Input<String> cloudProduct,

  /// The enrollment level of the service.
  /// Default value is `BLOCK_ALL`.
  /// Possible values are: `BLOCK_ALL`.
  final pulumi.Input<String?>? enrollmentLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudProduct': cloudProduct,
      'enrollmentLevel': ?enrollmentLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudProduct: pulumi.decodeInput(
        map['cloudProduct'],
        pulumi.decodeString,
      ),
      enrollmentLevel: pulumi.decodeOptionalInput(
        map['enrollmentLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
