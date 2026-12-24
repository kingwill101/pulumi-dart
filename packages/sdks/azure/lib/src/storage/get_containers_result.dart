// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_containers_container.dart';

/// Result data returned by getContainers.
class const GetContainersResult({
  /// A `containers` block as defined below.
  final List<GetContainersContainer>? containers,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? namePrefix,
  final String? storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers': ?switch (containers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetContainersContainer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'namePrefix': ?namePrefix,
      'storageAccountId': ?storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptional(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, GetContainersContainer.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
