// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_servers_db_server_property.dart';

class const GetDbServersDbServer({
  /// The Display name
  required final pulumi.Input<String> displayName,
  required final pulumi.Input<List<GetDbServersDbServerProperty>> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'properties':
          pulumi.Input.mapInputValue<
            List<GetDbServersDbServerProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetDbServersDbServerProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDbServersDbServerProperty.fromMap,
        ),
      ),
    );
  }
}
