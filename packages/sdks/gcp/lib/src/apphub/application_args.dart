// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_attributes.dart';
import 'application_scope.dart';

/// {@template pulumi_apphub_application_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_apphub_application_application_args_doc}
class const ApplicationArgs({
  /// Required. The Application identifier.
  required final pulumi.Input<String> applicationId,

  /// Consumer provided attributes.
  /// Structure is documented below.
  final pulumi.Input<ApplicationAttributes?>? attributes,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. User-defined description of an Application.
  final pulumi.Input<String?>? description,

  /// Optional. User-defined name for the Application.
  final pulumi.Input<String?>? displayName,

  /// Part of `parent`. See documentation of `projectsId`.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Scope of an application.
  /// Structure is documented below.
  required final pulumi.Input<ApplicationScope> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'location': location,
      'project': ?project,
      'scope':
          pulumi.Input.mapInputValue<ApplicationScope, Map<String, dynamic>>(
            scope,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        ApplicationAttributes.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scope: pulumi.decodeObjectInput(map['scope'], ApplicationScope.fromMap),
    );
  }
}
