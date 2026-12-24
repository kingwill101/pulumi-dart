// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedZonesManagedZone({
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> dnsName,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> managedZoneId,
  final pulumi.Input<String?>? name,
  required final pulumi.Input<List<String>> nameServers,

  /// The ID of the project containing Google Cloud DNS zones. If this is not provided the default project will be used.
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'dnsName': dnsName,
      'id': id,
      'managedZoneId': managedZoneId,
      'name': ?name,
      'nameServers': nameServers,
      'project': ?project,
      'visibility': visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      managedZoneId: pulumi.decodeInput(
        map['managedZoneId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      visibility: pulumi.decodeInput(map['visibility'], pulumi.decodeString),
    );
  }
}
