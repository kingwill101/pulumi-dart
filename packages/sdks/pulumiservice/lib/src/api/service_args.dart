// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_services_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_api_services_service_args_doc}
class const ServiceArgs({
  /// an optional description of the service
  required final pulumi.Input<String> description,

  /// an optional list of items to add during service creation
  required final pulumi.Input<List<dynamic>> items,

  /// The name of the service. Between 1 and 80 characters.
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// the service owner name
  required final pulumi.Input<String> ownerName,

  /// the service owner type
  required final pulumi.Input<String> ownerType,

  /// an optional list of properties to set on the service
  required final pulumi.Input<List<dynamic>> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'items': items,
      'name': name,
      'orgName': orgName,
      'ownerName': ownerName,
      'ownerType': ownerType,
      'properties': properties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      ownerName: pulumi.decodeInput(map['ownerName'], pulumi.decodeString),
      ownerType: pulumi.decodeInput(map['ownerType'], pulumi.decodeString),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
