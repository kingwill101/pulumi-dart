// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'session_container_response.dart';
import 'session_ingress_response.dart';
import 'session_registry_credentials_response.dart';

/// Custom container configuration.
class const CustomContainerTemplateResponse({
  /// List of container definitions for the sessions of the session pool.
  final pulumi.Input<List<SessionContainerResponse>?>? containers,

  /// Session pool ingress configuration.
  final pulumi.Input<SessionIngressResponse?>? ingress,

  /// Private container registry credentials for containers used by the sessions of the session pool.
  final pulumi.Input<SessionRegistryCredentialsResponse?>? registryCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<SessionContainerResponse>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  SessionContainerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            SessionIngressResponse,
            Map<String, dynamic>
          >(ingress, (value) => value.toMap()),
      'registryCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            SessionRegistryCredentialsResponse,
            Map<String, dynamic>
          >(registryCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, SessionContainerResponse.fromMap),
      ),
      ingress: pulumi.decodeOptionalObjectInput(
        map['ingress'],
        SessionIngressResponse.fromMap,
      ),
      registryCredentials: pulumi.decodeOptionalObjectInput(
        map['registryCredentials'],
        SessionRegistryCredentialsResponse.fromMap,
      ),
    );
  }
}
