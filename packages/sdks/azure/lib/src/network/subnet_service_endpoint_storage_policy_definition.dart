// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubnetServiceEndpointStoragePolicyDefinition({
  /// The description of this Subnet Service Endpoint Storage Policy Definition.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Subnet Service Endpoint Storage Policy Definition.
  required final pulumi.Input<String> name,

  /// The type of service resources. Valid values are `Microsoft.Storage` or `Global`. When the `serviceResources` property contains resource IDs, this property must be `Microsoft.Storage`. When the `serviceResources` property contains Aliases, this property must be `Global`. Defaults to `Microsoft.Storage`.
  final pulumi.Input<String?>? service,

  /// Specifies a list of resources or aliases that this Subnet Service Endpoint Storage Policy Definition applies to.
  ///
  /// &gt; **Note:** The `serviceResources` property must contain either Aliases or Resource IDs, but not both.
  required final pulumi.Input<List<String>> serviceResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'service': ?service,
      'serviceResources': serviceResources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      serviceResources: pulumi.decodeInput(
        map['serviceResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
