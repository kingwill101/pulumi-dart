// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorized_application_properties.dart';

/// {@template pulumi_providerhub_authorized_application_args_doc}
/// The set of arguments for AuthorizedApplication.
/// {@endtemplate}
/// {@macro pulumi_providerhub_authorized_application_args_doc}
class const AuthorizedApplicationArgs({
  /// The application ID.
  final pulumi.Input<String?>? applicationId,
  final pulumi.Input<AuthorizedApplicationProperties?>? properties,

  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizedApplicationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerNamespace': providerNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AuthorizedApplicationProperties.fromMap,
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
