// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayAppTypesListResult({
  /// Identify the type of this application. Multiple applications can share the same type. Refers to the `id` of a returned application type.
  required final pulumi.Input<int> applicationTypeId,
  required final pulumi.Input<String> createdAt,

  /// Provide a short summary of applications with this type.
  required final pulumi.Input<String> description,

  /// Identify this application. Only one application per ID.
  required final pulumi.Input<int> id,

  /// Specify the name of the application or application type.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationTypeId': applicationTypeId,
      'createdAt': createdAt,
      'description': description,
      'id': id,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationTypeId: pulumi.decodeInput(
        map['applicationTypeId'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
