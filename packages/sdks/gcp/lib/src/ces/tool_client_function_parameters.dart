// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolClientFunctionParameters({
  /// Defines the schema for additional properties allowed in an object.
  /// The value must be a valid JSON string representing the Schema object.
  /// (Note: OpenAPI also allows a boolean, this definition expects a Schema JSON).
  final pulumi.Input<String?>? additionalProperties,

  /// The instance value should be valid against at least one of the schemas in this list.
  final pulumi.Input<String?>? anyOf,

  /// Default value of the data. Represents a dynamically typed value
  /// which can be either null, a number, a string, a boolean, a struct,
  /// or a list of values. The provided default value must be compatible
  /// with the defined 'type' and other schema constraints.
  final pulumi.Input<String?>? default_,

  /// A map of definitions for use by ref. Only allowed at the root of the schema.
  final pulumi.Input<String?>? defs,

  /// The description of the data.
  final pulumi.Input<String?>? description,

  /// Possible values of the element of primitive type with enum format.
  /// Examples:
  /// 1. We can define direction as :
  /// {type:STRING, format:enum, enum:["EAST", NORTH", "SOUTH", "WEST"]}
  /// 2. We can define apartment number as :
  /// {type:INTEGER, format:enum, enum:["101", "201", "301"]}
  final pulumi.Input<List<String>?>? enums,

  /// Schema of the elements of Type.ARRAY.
  final pulumi.Input<String?>? items,

  /// Maximum number of the elements for Type.ARRAY. (int64 format)
  final pulumi.Input<int?>? maxItems,

  /// Maximum value for Type.INTEGER and Type.NUMBER.
  final pulumi.Input<double?>? maximum,

  /// Minimum number of the elements for Type.ARRAY. (int64 format)
  final pulumi.Input<int?>? minItems,

  /// Minimum value for Type.INTEGER and Type.NUMBER.
  final pulumi.Input<double?>? minimum,

  /// Indicates if the value may be null.
  final pulumi.Input<bool?>? nullable,

  /// Schemas of initial elements of Type.ARRAY.
  final pulumi.Input<String?>? prefixItems,

  /// Properties of Type.OBJECT.
  final pulumi.Input<String?>? properties,

  /// Allows indirect references between schema nodes. The value should be a
  /// valid reference to a child of the root `defs`.
  /// For example, the following schema defines a reference to a schema node
  /// named "Pet":
  /// type: object
  /// properties:
  /// pet:
  /// ref: #/defs/Pet
  /// defs:
  /// Pet:
  /// type: object
  /// properties:
  /// name:
  /// type: string
  /// The value of the "pet" property is a reference to the schema node
  /// named "Pet".
  /// See details in
  /// https://json-schema.org/understanding-json-schema/structuring.
  final pulumi.Input<String?>? ref,

  /// Required properties of Type.OBJECT.
  final pulumi.Input<List<String>?>? requireds,

  /// The title of the schema.
  final pulumi.Input<String?>? title,

  /// The type of the data.
  /// Possible values:
  /// STRING
  /// INTEGER
  /// NUMBER
  /// BOOLEAN
  /// OBJECT
  /// ARRAY
  required final pulumi.Input<String> type,

  /// Indicate the items in the array must be unique. Only applies to TYPE.ARRAY.
  final pulumi.Input<bool?>? uniqueItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'anyOf': ?anyOf,
      'default': ?default_,
      'defs': ?defs,
      'description': ?description,
      'enums': ?enums,
      'items': ?items,
      'maxItems': ?maxItems,
      'maximum': ?maximum,
      'minItems': ?minItems,
      'minimum': ?minimum,
      'nullable': ?nullable,
      'prefixItems': ?prefixItems,
      'properties': ?properties,
      'ref': ?ref,
      'requireds': ?requireds,
      'title': ?title,
      'type': type,
      'uniqueItems': ?uniqueItems,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        pulumi.decodeString,
      ),
      anyOf: pulumi.decodeOptionalInput(map['anyOf'], pulumi.decodeString),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeString),
      defs: pulumi.decodeOptionalInput(map['defs'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enums: pulumi.decodeOptionalInput(
        map['enums'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      items: pulumi.decodeOptionalInput(map['items'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      maximum: pulumi.decodeOptionalInput(map['maximum'], pulumi.decodeNumber),
      minItems: pulumi.decodeOptionalInput(map['minItems'], pulumi.decodeInt),
      minimum: pulumi.decodeOptionalInput(map['minimum'], pulumi.decodeNumber),
      nullable: pulumi.decodeOptionalInput(map['nullable'], pulumi.decodeBool),
      prefixItems: pulumi.decodeOptionalInput(
        map['prefixItems'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        pulumi.decodeString,
      ),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      requireds: pulumi.decodeOptionalInput(
        map['requireds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uniqueItems: pulumi.decodeOptionalInput(
        map['uniqueItems'],
        pulumi.decodeBool,
      ),
    );
  }
}
