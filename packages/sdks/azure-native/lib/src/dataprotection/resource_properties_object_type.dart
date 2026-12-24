import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the specific object - used for deserializing
enum ResourcePropertiesObjectType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefaultResourceProperties("DefaultResourceProperties");

  static ResourcePropertiesObjectType fromValue(String value) =>
      switch (value) {
        "DefaultResourceProperties" => .valueDefaultResourceProperties,
        _ => throw ArgumentError(
          'Unknown ResourcePropertiesObjectType value: $value',
        ),
      };
}
