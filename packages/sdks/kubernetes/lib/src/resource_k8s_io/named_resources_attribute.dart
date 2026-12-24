// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_resources_int_slice.dart';
import 'named_resources_string_slice.dart';

/// NamedResourcesAttribute is a combination of an attribute name and its value.
class const NamedResourcesAttribute({
  /// BoolValue is a true/false value.
  final pulumi.Input<bool?>? bool_,

  /// IntValue is a 64-bit integer.
  final pulumi.Input<int?>? int_,

  /// IntSliceValue is an array of 64-bit integers.
  final pulumi.Input<NamedResourcesIntSlice?>? intSlice,

  /// Name is unique identifier among all resource instances managed by the driver on the node. It must be a DNS subdomain.
  required final pulumi.Input<String> name,

  /// QuantityValue is a quantity.
  final pulumi.Input<String?>? quantity,

  /// StringValue is a string.
  final pulumi.Input<String?>? string_,

  /// StringSliceValue is an array of strings.
  final pulumi.Input<NamedResourcesStringSlice?>? stringSlice,

  /// VersionValue is a semantic version according to semver.org spec 2.0.0.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bool': ?bool_,
      'int': ?int_,
      'intSlice':
          ?pulumi.Input.mapOptionalInputValue<
            NamedResourcesIntSlice,
            Map<String, dynamic>
          >(intSlice, (value) => value.toMap()),
      'name': name,
      'quantity': ?quantity,
      'string': ?string_,
      'stringSlice':
          ?pulumi.Input.mapOptionalInputValue<
            NamedResourcesStringSlice,
            Map<String, dynamic>
          >(stringSlice, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bool_: pulumi.decodeOptionalInput(map['bool'], pulumi.decodeBool),
      int_: pulumi.decodeOptionalInput(map['int'], pulumi.decodeInt),
      intSlice: pulumi.decodeOptionalObjectInput(
        map['intSlice'],
        NamedResourcesIntSlice.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      quantity: pulumi.decodeOptionalInput(
        map['quantity'],
        pulumi.decodeString,
      ),
      string_: pulumi.decodeOptionalInput(map['string'], pulumi.decodeString),
      stringSlice: pulumi.decodeOptionalObjectInput(
        map['stringSlice'],
        NamedResourcesStringSlice.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
