// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_control_plane_access_control_plane_access_args_doc}
/// The set of arguments for ControlPlaneAccess.
/// {@endtemplate}
/// {@macro pulumi_apigee_control_plane_access_control_plane_access_args_doc}
class const ControlPlaneAccessArgs({
  /// Array of service accounts authorized to publish analytics data to the control plane, each specified using the following format: `serviceAccount:service-account-name`.
  /// The `service-account-name` is formatted like an email address. For example: serviceAccount@my_project_id.iam.gserviceaccount.com
  /// You might specify multiple service accounts, for example, if you have multiple environments and wish to assign a unique service account to each one.
  final pulumi.Input<List<String>?>? analyticsPublisherIdentities,

  /// Name of the Apigee organization.
  final pulumi.Input<String?>? name,

  /// Array of service accounts to grant access to control plane resources (for the Synchronizer component), each specified using the following format: `serviceAccount:service-account-name`.
  /// The `service-account-name` is formatted like an email address. For example: serviceAccount@my_project_id.iam.gserviceaccount.com
  /// You might specify multiple service accounts, for example, if you have multiple environments and wish to assign a unique service account to each one.
  /// The service accounts must have **Apigee Synchronizer Manager** role. See also [Create service accounts](https://cloud.google.com/apigee/docs/hybrid/v1.8/sa-about#create-the-service-accounts).
  final pulumi.Input<List<String>?>? synchronizerIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsPublisherIdentities': ?analyticsPublisherIdentities,
      'name': ?name,
      'synchronizerIdentities': ?synchronizerIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsPublisherIdentities: pulumi.decodeOptionalInput(
        map['analyticsPublisherIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      synchronizerIdentities: pulumi.decodeOptionalInput(
        map['synchronizerIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
