// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_app_hosting_default_domain_app_hosting_default_domain_args_doc}
/// The set of arguments for AppHostingDefaultDomain.
/// {@endtemplate}
/// {@macro pulumi_firebase_app_hosting_default_domain_app_hosting_default_domain_args_doc}
class const AppHostingDefaultDomainArgs({
  /// The ID of the Backend that this Domain is associated with
  required final pulumi.Input<String> backend,

  /// Whether the domain is disabled. Defaults to false.
  final pulumi.Input<bool?>? disabled,

  /// Id of the domain. For default domain, it should be {{backend}}--{{project_id}}.{{location}}.hosted.app
  required final pulumi.Input<String> domainId,

  /// The location of the Backend that this Domain is associated with
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backend': backend,
      'disabled': ?disabled,
      'domainId': domainId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backend: pulumi.decodeInput(map['backend'], pulumi.decodeString),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
