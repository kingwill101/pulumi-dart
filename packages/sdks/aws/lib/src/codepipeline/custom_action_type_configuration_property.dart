// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomActionTypeConfigurationProperty({
  /// The description of the action configuration property.
  final pulumi.Input<String?>? description,

  /// Whether the configuration property is a key.
  required final pulumi.Input<bool> key,

  /// The name of the action configuration property.
  required final pulumi.Input<String> name,

  /// Indicates that the property will be used in conjunction with PollForJobs.
  final pulumi.Input<bool?>? queryable,

  /// Whether the configuration property is a required value.
  required final pulumi.Input<bool> required,

  /// Whether the configuration property is secret.
  required final pulumi.Input<bool> secret,

  /// The type of the configuration property. Valid values: `String`, `Number`, `Boolean`
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'key': key,
      'name': name,
      'queryable': ?queryable,
      'required': required,
      'secret': secret,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      queryable: pulumi.decodeOptionalInput(
        map['queryable'],
        pulumi.decodeBool,
      ),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
