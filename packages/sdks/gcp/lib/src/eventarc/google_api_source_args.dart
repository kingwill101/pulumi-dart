// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_api_source_logging_config.dart';
import 'google_api_source_organization_subscription.dart';
import 'google_api_source_project_subscriptions.dart';

/// {@template pulumi_eventarc_google_api_source_google_api_source_args_doc}
/// The set of arguments for GoogleApiSource.
/// {@endtemplate}
/// {@macro pulumi_eventarc_google_api_source_google_api_source_args_doc}
class const GoogleApiSourceArgs({
  /// Resource annotations.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Resource name of a KMS crypto key (managed by the user) used to
  /// encrypt/decrypt their event data.
  /// It must match the pattern
  /// `projects/*/locations/*/keyRings/*/cryptoKeys/*`.
  final pulumi.Input<String?>? cryptoKeyName,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Destination is the message bus that the GoogleApiSource is delivering to.
  /// It must be point to the full resource name of a MessageBus. Format:
  /// "projects/{PROJECT_ID}/locations/{region}/messagesBuses/{MESSAGE_BUS_ID)
  required final pulumi.Input<String> destination,

  /// Resource display name.
  final pulumi.Input<String?>? displayName,

  /// The user-provided ID to be assigned to the GoogleApiSource. It should match
  /// the format `^a-z?$`.
  required final pulumi.Input<String> googleApiSourceId,

  /// Resource labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The configuration for Platform Telemetry logging for Eventarc Advanced
  /// resources.
  /// Structure is documented below.
  final pulumi.Input<GoogleApiSourceLoggingConfig?>? loggingConfig,

  /// Config to enable subscribing to events from all projects in the
  /// GoogleApiSource's org.
  /// Structure is documented below.
  final pulumi.Input<GoogleApiSourceOrganizationSubscription?>?
  organizationSubscription,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Config to enable subscribing to all events from a list of projects.
  /// All the projects must be in the same org as the GoogleApiSource.
  /// Structure is documented below.
  final pulumi.Input<GoogleApiSourceProjectSubscriptions?>?
  projectSubscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'cryptoKeyName': ?cryptoKeyName,
      'deletionPolicy': ?deletionPolicy,
      'destination': destination,
      'displayName': ?displayName,
      'googleApiSourceId': googleApiSourceId,
      'labels': ?labels,
      'location': location,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleApiSourceLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'organizationSubscription':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleApiSourceOrganizationSubscription,
            Map<String, dynamic>
          >(organizationSubscription, (value) => value.toMap()),
      'project': ?project,
      'projectSubscriptions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleApiSourceProjectSubscriptions,
            Map<String, dynamic>
          >(projectSubscriptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cryptoKeyName: pulumi.decodeOptionalInput(
        map['cryptoKeyName'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      googleApiSourceId: pulumi.decodeInput(
        map['googleApiSourceId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        GoogleApiSourceLoggingConfig.fromMap,
      ),
      organizationSubscription: pulumi.decodeOptionalObjectInput(
        map['organizationSubscription'],
        GoogleApiSourceOrganizationSubscription.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      projectSubscriptions: pulumi.decodeOptionalObjectInput(
        map['projectSubscriptions'],
        GoogleApiSourceProjectSubscriptions.fromMap,
      ),
    );
  }
}
