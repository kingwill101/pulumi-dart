// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_resources_attribute.dart';

/// NamedResourcesInstance represents one individual hardware instance that can be selected based on its attributes.
class const NamedResourcesInstance({
  /// Attributes defines the attributes of this resource instance. The name of each attribute must be unique.
  final pulumi.Input<List<NamedResourcesAttribute>?>? attributes,

  /// Name is unique identifier among all resource instances managed by the driver on the node. It must be a DNS subdomain.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamedResourcesAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  NamedResourcesAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) =>
            pulumi.decodeObjectList(value, NamedResourcesAttribute.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
