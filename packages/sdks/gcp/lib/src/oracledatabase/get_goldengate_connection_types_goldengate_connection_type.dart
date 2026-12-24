// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGoldengateConnectionTypesGoldengateConnectionType({
  /// The connection type of the Goldengate Connection Type resource.
  required final pulumi.Input<String> connectionType,

  /// The name of the Goldengate Connection Type resource.
  required final pulumi.Input<String> name,

  /// An array of technologyTypes supported for the connection type.
  required final pulumi.Input<List<String>> technologyTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionType': connectionType,
      'name': name,
      'technologyTypes': technologyTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionType: pulumi.decodeInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      technologyTypes: pulumi.decodeInput(
        map['technologyTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
