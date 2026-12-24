// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_app_secret_response.dart';

/// Result data returned by listContainerAppSecrets.
class const ListContainerAppSecretsResult({
  /// Collection of resources.
  final List<ContainerAppSecretResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ContainerAppSecretResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerAppSecretResponse.fromMap),
      ),
    );
  }
}
